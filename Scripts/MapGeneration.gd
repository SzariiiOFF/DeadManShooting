extends Node2D

var GroundLayer
var WallLayer

var width = 5
var height = 5

func _ready() -> void:
	GroundLayer = get_node("GroundLayer")
	WallLayer = get_node("WallLayer")
	GenerateMap()

func GenerateMap() -> void:
	GenerateSquareRoom(10, Vector2(-2, -2))
	GenerateSquareRoom(10, Vector2(-1 + 10, -1 + 10))
			
func GenerateSquareRoom(size: int, position: Vector2) -> void:
	
	WallLayer.set_cell(Vector2(position.x + -1, position.y + -1), 0, Vector2(0, 3))
	WallLayer.set_cell(Vector2(position.x + size, position.y + -1), 0, Vector2(1, 3))
	WallLayer.set_cell(Vector2(position.x + size, position.y + size), 0, Vector2(3, 0))
	WallLayer.set_cell(Vector2(position.x + -1, position.y + size), 0, Vector2(0, 0))
	
	for x in range(size):
		for y in range(size):
			GroundLayer.set_cell(Vector2(position.x + x, position.y + y), 0, Vector2(0, 2))
			
			if x == 0:
				WallLayer.set_cell(Vector2(position.x - 1, position.y + y), 0, Vector2(2, 1))
			if x == size - 1:
				WallLayer.set_cell(Vector2(position.x + size, position.y + y), 0, Vector2(2, 1))
			if y == 0:
				WallLayer.set_cell(Vector2(position.x + x, position.y - 1), 0, Vector2(1, 0))
			if y == size - 1:
				WallLayer.set_cell(Vector2(position.x + x, position.y + size), 0, Vector2(1, 0))
				
	print(GroundLayer.get_cell_source_id(position))
	print(WallLayer.get_cell_source_id(Vector2(position.x - 1, position.y)))
	
