extends Node2D

var GroundLayer
var WallLayer

var width = 5
var height = 5

var Random

func _ready() -> void:
	GroundLayer = get_node("GroundLayer")
	WallLayer = get_node("WallLayer")
	Random = RandomNumberGenerator.new()
	GenerateMap()

func GenerateMap() -> void:
	#GenerateSquareRoom(10, Vector2(-2, -2))
	#GenerateSquareRoom(10, Vector2(-1 + 10, -1 + 10))
	GenerateRoom(5, Vector2(0, 0), Vector2(1, 0))
	#GroundLayer.set_cell(Vector2(3, -2), 0, Vector2(0, 2))
			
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

var rooms = 0
var maxRooms = 5

func GenerateRoom(size: int, position: Vector2, direction: Vector2) -> void:	
	### Floor ###
	var sizeTop = size / 2
	var sizeBottom = size - sizeTop - 1
	
	for x in range(size):
		var newPos
		if direction == Vector2(1, 0): # Right
			newPos = Vector2(position.x + x, position.y)
		elif direction == Vector2(-1, 0): # Left
			newPos = Vector2(position.x - x, position.y)
		elif direction == Vector2(0, 1): # Top
			newPos = Vector2(position.x - sizeTop + x, position.y - sizeBottom)
		elif direction == Vector2(0, -1): # Bottom
			newPos = Vector2(position.x - sizeTop + x, position.y + sizeTop)
			
		GroundLayer.set_cell(newPos, 0, Vector2(0, 2))
		for y in range(sizeTop):
			GroundLayer.set_cell(Vector2(newPos.x, newPos.y - y - 1), 0, Vector2(0, 2))
			pass
		for y in range(sizeBottom):
			GroundLayer.set_cell(Vector2(newPos.x, newPos.y + y + 1), 0, Vector2(0, 2))
			pass
	### Floor ###
	
	var newPos = Vector2(position.x, position.y) 
	
	if direction == Vector2(1, 0):
		newPos = Vector2(position.x, position.y)
	elif direction == Vector2(-1, 0):
		newPos = Vector2(position.x - size + 1, position.y)
	elif direction == Vector2(0, 1):
		newPos = Vector2(position.x - sizeTop, position.y - sizeBottom)
	else :
		newPos = Vector2(position.x - sizeTop, position.y + sizeTop)
	
	### Walls ###
	for x in range(size):
		if !WallLayer.get_cell_atlas_coords(Vector2(newPos.x + x, newPos.y - sizeTop - 1)) == Vector2i(0, 1):
			WallLayer.set_cell(Vector2(newPos.x + x, newPos.y - sizeTop - 1), 0, Vector2i(1, 0))
		
		if !WallLayer.get_cell_atlas_coords(Vector2(newPos.x + x, newPos.y + sizeBottom + 1)) == Vector2i(0, 1):
			WallLayer.set_cell(Vector2(newPos.x + x, newPos.y + sizeBottom + 1), 0, Vector2i(1, 0))
		
	for y in range(size):
		if !WallLayer.get_cell_atlas_coords(Vector2(newPos.x - 1, newPos.y - sizeTop + y)) == Vector2i(3, 1):
			WallLayer.set_cell(Vector2(newPos.x - 1, newPos.y - sizeTop + y), 0, Vector2i(2, 1))
			
		if !WallLayer.get_cell_atlas_coords(Vector2(newPos.x + size, newPos.y - sizeTop + y)) == Vector2i(3, 1):
			WallLayer.set_cell(Vector2(newPos.x + size, newPos.y - sizeTop + y), 0, Vector2i(2, 1))
	
	## Top Left Corner ##
	if WallLayer.get_cell_atlas_coords(Vector2(newPos.x, newPos.y - sizeTop - 1)) == Vector2i(1, 0) and WallLayer.get_cell_atlas_coords(Vector2(newPos.x - 1, newPos.y - sizeTop)) == Vector2i(2, 1):
		WallLayer.set_cell(Vector2(newPos.x - 1, newPos.y - sizeTop - 1), 0, Vector2i(0, 3))
	## Top Left Corner ##
	
	## Top Right Corner ##
	if WallLayer.get_cell_atlas_coords(Vector2(newPos.x + size - 1, newPos.y - sizeTop - 1)) == Vector2i(1, 0) and WallLayer.get_cell_atlas_coords(Vector2(newPos.x + size, newPos.y - sizeTop)) == Vector2i(2, 1):
		WallLayer.set_cell(Vector2(newPos.x + size, newPos.y - sizeTop - 1), 0, Vector2i(1, 3))
	## Top Right Corrner ##
	
	## Bottom Left Corner ##
	if WallLayer.get_cell_atlas_coords(Vector2(newPos.x, newPos.y + sizeBottom + 1)) == Vector2i(1, 0) and WallLayer.get_cell_atlas_coords(Vector2(newPos.x - 1, newPos.y + sizeBottom)) == Vector2i(2, 1):
		WallLayer.set_cell(Vector2(newPos.x + - 1, newPos.y + sizeBottom + 1), 0, Vector2i(0, 0))
	## Bottom Left Corner ##
	
	## Bottom Right Corner ##
	if WallLayer.get_cell_atlas_coords(Vector2(newPos.x + size - 1, newPos.y + sizeBottom + 1)) == Vector2i(1, 0) and WallLayer.get_cell_atlas_coords(Vector2(newPos.x + size, newPos.y + sizeBottom)) == Vector2i(2, 1):
		WallLayer.set_cell(Vector2(newPos.x + size, newPos.y + sizeBottom + 1), 0, Vector2i(3, 0))
	## Bottom Right Corner ##
	
	## Top Left Vertical T-Section ##
	if WallLayer.get_cell_atlas_coords(Vector2(newPos.x, newPos.y - sizeTop - 1)) == Vector2i(1, 0) and WallLayer.get_cell_atlas_coords(Vector2(newPos.x - 1, newPos.y - sizeTop)) == Vector2i(2, 1) and WallLayer.get_cell_atlas_coords(Vector2(newPos.x - 2, newPos.y - sizeTop - 1)) == Vector2i(-1, -1) and WallLayer.get_cell_atlas_coords(Vector2(newPos.x - 1, newPos.y - sizeTop - 2)) == Vector2i(2, 1):
		WallLayer.set_cell(Vector2(newPos.x - 1, newPos.y - sizeTop - 1), 0, Vector2i(0, 3))
	## Top Left Vertical T-Section ##
	
	## Top Right Vertical T-Section ##
	if WallLayer.get_cell_atlas_coords(Vector2(newPos.x + size - 1, newPos.y - sizeTop - 1)) == Vector2i(1, 0) and WallLayer.get_cell_atlas_coords(Vector2(newPos.x + size, newPos.y - sizeTop)) == Vector2i(2, 1) and WallLayer.get_cell_atlas_coords(Vector2(newPos.x + size + 1, newPos.y - sizeTop - 1)) == Vector2i(-1, -1) and WallLayer.get_cell_atlas_coords(Vector2(newPos.x + size, newPos.y - sizeTop - 2)) == Vector2i(2, 1):
		WallLayer.set_cell(Vector2(newPos.x + size, newPos.y - sizeTop - 1), 0, Vector2i(1, 3))
	## Top Right Vertical T-Section ##
	
	## Bottom Left Vertical T-Section ##
	if WallLayer.get_cell_atlas_coords(Vector2(newPos.x, newPos.y + sizeBottom + 1)) == Vector2i(1, 0) and WallLayer.get_cell_atlas_coords(Vector2(newPos.x - 1, newPos.y + sizeBottom)) == Vector2i(2, 1) and WallLayer.get_cell_atlas_coords(Vector2(newPos.x - 2, newPos.y + sizeBottom + 1)) == Vector2i(-1, -1) and WallLayer.get_cell_atlas_coords(Vector2(newPos.x - 1, newPos.y + sizeBottom + 2)) == Vector2i(2, 1):
		WallLayer.set_cell(Vector2(newPos.x + - 1, newPos.y + sizeBottom + 1), 0, Vector2i(0, 3))
	## Bottom Left Vertical T-Section ##
	
	## Bottom Right Vertical T-Section ##
	if WallLayer.get_cell_atlas_coords(Vector2(newPos.x + size - 1, newPos.y + sizeBottom + 1)) == Vector2i(1, 0) and WallLayer.get_cell_atlas_coords(Vector2(newPos.x + size, newPos.y + sizeBottom)) == Vector2i(2, 1) and WallLayer.get_cell_atlas_coords(Vector2(newPos.x + size + 1, newPos.y + sizeBottom + 1)) == Vector2i(-1, -1) and WallLayer.get_cell_atlas_coords(Vector2(newPos.x + size, newPos.y + sizeBottom + 2)) == Vector2i(2, 1):
		WallLayer.set_cell(Vector2(newPos.x + size, newPos.y + sizeBottom + 1), 0, Vector2i(1, 3))
	## Bottom Right Vertical T-Section ##
	
	## Top Left T-Section ##
	if WallLayer.get_cell_atlas_coords(Vector2(newPos.x, newPos.y - sizeTop - 1)) == Vector2i(1, 0) and WallLayer.get_cell_atlas_coords(Vector2(newPos.x - 1, newPos.y - sizeTop)) == Vector2i(2, 1) and WallLayer.get_cell_atlas_coords(Vector2(newPos.x - 2, newPos.y - sizeTop - 1)) == Vector2i(1, 0): #and WallLayer.get_cell_atlas_coords(Vector2(newPos.x - 1, newPos.y - sizeTop - 2)) == Vector2i(2, 1):
		WallLayer.set_cell(Vector2(newPos.x - 1, newPos.y - sizeTop - 1), 0, Vector2i(2, 0))
	## Top Left T-Section ##
	
	## Top Right T-Section ##
	if WallLayer.get_cell_atlas_coords(Vector2(newPos.x + size - 1, newPos.y - sizeTop - 1)) == Vector2i(1, 0) and WallLayer.get_cell_atlas_coords(Vector2(newPos.x + size, newPos.y - sizeTop)) == Vector2i(2, 1) and WallLayer.get_cell_atlas_coords(Vector2(newPos.x + size + 1, newPos.y - sizeTop - 1)) == Vector2i(1, 0): #and WallLayer.get_cell_atlas_coords(Vector2(newPos.x + size, newPos.y - sizeTop - 2)) == Vector2i(2, 1):
		WallLayer.set_cell(Vector2(newPos.x + size, newPos.y - sizeTop - 1), 0, Vector2i(2, 0))
	## Top Right T-Section ##
	
	## Bottom Left T-Section ##
	if WallLayer.get_cell_atlas_coords(Vector2(newPos.x, newPos.y + sizeBottom + 1)) == Vector2i(1, 0) and WallLayer.get_cell_atlas_coords(Vector2(newPos.x - 1, newPos.y + sizeBottom)) == Vector2i(2, 1) and WallLayer.get_cell_atlas_coords(Vector2(newPos.x - 2, newPos.y + sizeBottom + 1)) == Vector2i(1, 0) and WallLayer.get_cell_atlas_coords(Vector2(newPos.x - 1, newPos.y + sizeBottom + 2)) == Vector2i(2, 1):
		WallLayer.set_cell(Vector2(newPos.x + - 1, newPos.y + sizeBottom + 1), 0, Vector2i(2, 0))
	## Bottom Left T-Section ##
	
	## Bottom Right T-Section ##
	if WallLayer.get_cell_atlas_coords(Vector2(newPos.x + size - 1, newPos.y + sizeBottom + 1)) == Vector2i(1, 0) and WallLayer.get_cell_atlas_coords(Vector2(newPos.x + size, newPos.y + sizeBottom)) == Vector2i(2, 1) and WallLayer.get_cell_atlas_coords(Vector2(newPos.x + size + 1, newPos.y + sizeBottom + 1)) == Vector2i(1, 0) and WallLayer.get_cell_atlas_coords(Vector2(newPos.x + size, newPos.y + sizeBottom + 2)) == Vector2i(2, 1):
		WallLayer.set_cell(Vector2(newPos.x + size, newPos.y + sizeBottom + 1), 0, Vector2i(2, 0))
	## Bottom Right T-Section ##
	
	## Bottom Left Straight Section ##
	if WallLayer.get_cell_atlas_coords(Vector2(newPos.x, newPos.y + sizeBottom + 1)) == Vector2i(1, 0) and WallLayer.get_cell_atlas_coords(Vector2(newPos.x - 1, newPos.y + sizeBottom)) == Vector2i(2, 1) and WallLayer.get_cell_atlas_coords(Vector2(newPos.x - 2, newPos.y + sizeBottom + 1)) == Vector2i(1, 0) and WallLayer.get_cell_atlas_coords(Vector2(newPos.x - 1, newPos.y + sizeBottom + 2)) == Vector2i(-1, -1):
		WallLayer.set_cell(Vector2(newPos.x + - 1, newPos.y + sizeBottom + 1), 0, Vector2i(1, 0))
	## Bottom Left Straight Section ##
	
	## Bottom Right Straight Section ##
	if WallLayer.get_cell_atlas_coords(Vector2(newPos.x + size - 1, newPos.y + sizeBottom + 1)) == Vector2i(1, 0) and WallLayer.get_cell_atlas_coords(Vector2(newPos.x + size, newPos.y + sizeBottom)) == Vector2i(2, 1) and WallLayer.get_cell_atlas_coords(Vector2(newPos.x + size + 1, newPos.y + sizeBottom + 1)) == Vector2i(1, 0) and WallLayer.get_cell_atlas_coords(Vector2(newPos.x + size, newPos.y + sizeBottom + 2)) == Vector2i(-1, -1):
		WallLayer.set_cell(Vector2(newPos.x + size, newPos.y + sizeBottom + 1), 0, Vector2i(1, 0))
	## Bottom Right Straight Section ##
	
	### Walls ###
	
	### Doors ###
	var doors = Random.randi_range(1, 3)
	
	if rooms >= maxRooms:
		doors = 0
		
		var randomNumberW = Random.randi_range(0, 4)
		var randomNumberC = Random.randi_range(0, 4)
		if randomNumberC == randomNumberW:
			doors = Random.randi_range(1, 3)
		

	for door in range(doors):
		var tries = 0
		var NewDoorPosition = Vector2i.ZERO
		var NewDoorDirection = Vector2i.ZERO
		var NewRoomPosition = Vector2i.ZERO
		var NewRoomDirection = Vector2i.ZERO
		
		while true:
			var doorDirection = randi_range(0, 3)
			
			if doorDirection == 0:
				if GroundLayer.get_cell_source_id(Vector2(newPos.x - 1, newPos.y)):
					NewDoorPosition = Vector2i(newPos.x - 1, newPos.y)
					NewDoorDirection = Vector2i(3, 1)
					NewRoomPosition = Vector2i(newPos.x - 2, newPos.y)
					NewRoomDirection = Vector2i(-1, 0)
					break
			elif doorDirection == 1:
				if GroundLayer.get_cell_source_id(Vector2(newPos.x + sizeTop, newPos.y - sizeTop - 1)):
					NewDoorPosition = Vector2i(newPos.x + sizeTop, newPos.y - sizeTop - 1)
					NewDoorDirection = Vector2i(0, 1)
					NewRoomPosition = Vector2i(newPos.x + sizeTop, newPos.y - sizeTop - 2)
					NewRoomDirection = Vector2i(0, 1)
					break
			elif doorDirection == 2:
				if GroundLayer.get_cell_source_id(Vector2(newPos.x + size, newPos.y)):
					NewDoorPosition = Vector2i(newPos.x + size, newPos.y)
					NewDoorDirection = Vector2i(3, 1)
					NewRoomPosition = Vector2i(newPos.x + size + 1, newPos.y)
					NewRoomDirection = Vector2i(1, 0)
					break
			else:
				if GroundLayer.get_cell_source_id(Vector2(newPos.x + sizeTop, newPos.y + sizeBottom + 1)):
					NewDoorPosition = Vector2i(newPos.x + sizeTop, newPos.y + sizeBottom + 1)
					NewDoorDirection = Vector2i(0, 1)
					NewRoomPosition = Vector2i(newPos.x + sizeTop, newPos.y + sizeBottom + 2)
					NewRoomDirection = Vector2i(0, -1)
					break
			
			if tries >= 50:
				break
			
			tries += 1
		
		if !NewRoomDirection == Vector2i.ZERO:
			GroundLayer.set_cell(NewDoorPosition, 0, Vector2i(0, 2))
			WallLayer.set_cell(NewDoorPosition, 0, NewDoorDirection)
			rooms += 1
			GenerateRoom(size, Vector2i(NewRoomPosition), NewRoomDirection)
	### Doors ###
