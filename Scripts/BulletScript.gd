extends Area2D

var lifeTime = 5
var bulletSpeed = 1250
var bulletDamage = 1

var WallLayer

var tracerLine

var penetration = 1
var penetrationDebounce = false

func _ready() -> void:
	var rootNode = get_tree().root
	var sceneNode = rootNode.get_child(0)
	var Map = sceneNode.get_node("Map")
	WallLayer = Map.get_node("WallLayer")
	tracerLine = get_node("Line2D")

func _process(delta: float) -> void:
	var move_vector = Vector2(bulletSpeed, 0).rotated(rotation)
	global_position += move_vector * delta * 2
	
	tracerLine.add_point(global_position)
	
	lifeTime -= delta
	
	if lifeTime <= 0:
		queue_free()
	
	for body in get_overlapping_bodies():
		var PositionCheck = WallLayer.local_to_map(WallLayer.to_local(global_position))
		## Walls ##
		if WallLayer.get_cell_atlas_coords(PositionCheck) == Vector2i(2, 1):
			queue_free()
		if WallLayer.get_cell_atlas_coords(PositionCheck) == Vector2i(1, 0):
			queue_free()
		## Walls ##
			
		## Corners ##
		if WallLayer.get_cell_atlas_coords(PositionCheck) == Vector2i(0, 0):
			queue_free()
		if WallLayer.get_cell_atlas_coords(PositionCheck) == Vector2i(3, 0):
			queue_free()
		if WallLayer.get_cell_atlas_coords(PositionCheck) == Vector2i(0, 3):
			queue_free()
		if WallLayer.get_cell_atlas_coords(PositionCheck) == Vector2i(1, 3):
			queue_free()
		if WallLayer.get_cell_atlas_coords(PositionCheck) == Vector2i(2, 0):
			queue_free()
		## Corners ##
			
		if WallLayer.get_cell_atlas_coords(PositionCheck) == Vector2i(0, 1) and !penetrationDebounce:
			penetrationDebounce = true
			if penetration <= 0:
				queue_free()
			penetration -= 1
		if WallLayer.get_cell_atlas_coords(PositionCheck) == Vector2i(3, 1) and !penetrationDebounce:
			penetrationDebounce = true
			if penetration <= 0:
				queue_free()
			penetration -= 1
			
		if WallLayer.get_cell_atlas_coords(PositionCheck) == Vector2i(-1, -1):
			penetrationDebounce = false
			
		if body.has_meta("Enemy") and not body.get_meta("Killed"):
			body.Kill(move_vector.normalized())
			queue_free()
