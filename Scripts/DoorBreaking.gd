extends Area2D

## Integrate this script into PlayerScript later

var basePosition = Vector2(125, 125)
var Player

var Map
var WallLayer

func _ready() -> void:
	position = basePosition
	Player = get_parent()
	
	var rootNode = get_tree().root
	var sceneNode = rootNode.get_child(0)
	var Map = sceneNode.get_node("Map")
	WallLayer = Map.get_node("WallLayer")

func _process(delta: float) -> void:
	if !Player.canBreakDoors: return
	
	var positiveLastDirection = Player.lastDirection
	if Player.lastDirection.x < 0:
		positiveLastDirection.x = Player.lastDirection.x * -1
	if Player.lastDirection.y < 0:
		positiveLastDirection.y = Player.lastDirection.y * -1
		
	var direction = (-Player.lastDirection / (Player.lastDirection / Player.lastDirection)) / positiveLastDirection
	
	if is_nan(direction.x):
		direction.x = 0
	if is_nan(direction.y):
		direction.y = 0
		
	position = basePosition * -direction
	
	var newPos = Vector2(global_position.x - 50, global_position.y)
	
	if get_overlapping_bodies().size() > 0:
		for x in range(10):
			for y in range(10):
				var PositionCheck = WallLayer.local_to_map(WallLayer.to_local(Vector2(newPos.x + (x * 10), newPos.y + (y * 10))))
				if WallLayer.get_cell_atlas_coords(PositionCheck) == Vector2i(0, 1):
					if Player.currentDashTime > 0:
						WallLayer.set_cell(PositionCheck, 0, Vector2i(1, 1))
						Player.DoorsBroken += 1
				if WallLayer.get_cell_atlas_coords(PositionCheck) == Vector2i(3, 1):
					if Player.currentDashTime > 0:
						WallLayer.set_cell(PositionCheck, 0, Vector2i(3, 2))
						Player.DoorsBroken += 1
