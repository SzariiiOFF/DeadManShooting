extends Node2D

var sceneNode

var GroundLayer
var WallLayer

var width = 5
var height = 5

var Random

var Enemy

func _ready() -> void:
	var rootNode = get_tree().root
	sceneNode = rootNode.get_child(0)
	
	GroundLayer = get_node("GroundLayer")
	WallLayer = get_node("WallLayer")
	
	Random = RandomNumberGenerator.new()
	Enemy = preload("res://Enemy.tscn")
	
	GenerateMap()

func GenerateMap() -> void:
	GenerateRoom(5, Vector2(0, 0), Vector2(1, 0))
			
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
var maxRooms = 15
var startingRoom = true

func spawnEnemy(roomPos: Vector2, roomSize: int):
	var enemiesToSpawn = Random.randi_range(1, roomSize / 2)
	roomSize -= 1
	
	for i in range(1):
		var posX = Random.randi_range(0, roomSize)
		var posY = Random.randi_range(0, roomSize)
		#var spawnPos = Vector2(GroundLayer.to_global(GroundLayer.map_to_local(Vector2(roomPos.x + posX, roomPos.y + posY))))
		var spawnPos = Vector2(GroundLayer.to_global(GroundLayer.map_to_local(roomPos)))
		
		var enemyToSpawn = Enemy.instantiate()
		enemyToSpawn.global_position = spawnPos

		sceneNode.get_node("Enemies").add_child(enemyToSpawn)
		#enemyToSpawn.global_position = spawnPos

func _process(delta: float) -> void:
	SpawnEnemies()

func SpawnEnemies() -> void:
	if arrayVector.size() <= 0: return
	for i in arrayVector:
		spawnEnemy(i, 5)
	
	arrayVector.clear()

var arrayVector = []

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
			
	
	### Enemy Spawning ##
	#if !startingRoom:
		#spawnEnemy(Vector2(newPos.x + 1, newPos.y - sizeTop + 1), size)
	#startingRoom = false
	### Enemy Spawning ##
	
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
		var CreateJustDoor = false
		
		while true:
			var doorDirection = randi_range(0, 3)
			
			if doorDirection == 0:
				if GroundLayer.get_cell_atlas_coords(Vector2(newPos.x - 1, newPos.y)) == Vector2i(-1, -1):
					if GroundLayer.get_cell_atlas_coords(Vector2(newPos.x - 2, newPos.y)) == Vector2i(0, 2):
						CreateJustDoor = true
					NewDoorPosition = Vector2i(newPos.x - 1, newPos.y)
					NewDoorDirection = Vector2i(3, 1)
					NewRoomPosition = Vector2i(newPos.x - 2, newPos.y)
					NewRoomDirection = Vector2i(-1, 0)
					break
			elif doorDirection == 1:
				if GroundLayer.get_cell_atlas_coords(Vector2(newPos.x + sizeTop, newPos.y - sizeTop - 1)) == Vector2i(-1, -1):
					if GroundLayer.get_cell_atlas_coords(Vector2(newPos.x + sizeTop, newPos.y - sizeTop - 2)) == Vector2i(0, 2):
						CreateJustDoor = true
					NewDoorPosition = Vector2i(newPos.x + sizeTop, newPos.y - sizeTop - 1)
					NewDoorDirection = Vector2i(0, 1)
					NewRoomPosition = Vector2i(newPos.x + sizeTop, newPos.y - sizeTop - 2)
					NewRoomDirection = Vector2i(0, 1)
					break
			elif doorDirection == 2:
				if GroundLayer.get_cell_atlas_coords(Vector2(newPos.x + size, newPos.y)) == Vector2i(-1, -1):
					if GroundLayer.get_cell_atlas_coords(Vector2(newPos.x + size + 1, newPos.y)) == Vector2i(0, 2):
						CreateJustDoor = true
					NewDoorPosition = Vector2i(newPos.x + size, newPos.y)
					NewDoorDirection = Vector2i(3, 1)
					NewRoomPosition = Vector2i(newPos.x + size + 1, newPos.y)
					NewRoomDirection = Vector2i(1, 0)
					break
			else:
				if GroundLayer.get_cell_atlas_coords(Vector2(newPos.x + sizeTop, newPos.y + sizeBottom + 1)) == Vector2i(-1, -1):
					if GroundLayer.get_cell_atlas_coords(Vector2(newPos.x + sizeTop, newPos.y + sizeBottom + 2)) == Vector2i(0, 2):
						CreateJustDoor = true
					NewDoorPosition = Vector2i(newPos.x + sizeTop, newPos.y + sizeBottom + 1)
					NewDoorDirection = Vector2i(0, 1)
					NewRoomPosition = Vector2i(newPos.x + sizeTop, newPos.y + sizeBottom + 2)
					NewRoomDirection = Vector2i(0, -1)
					break
			
			if tries >= 50:
				break
			
			tries += 1
			
		var EnemySpawnPos = Vector2i.ZERO
		
		if NewRoomDirection == Vector2i(-1, 0):
			EnemySpawnPos = Vector2i(NewRoomPosition.x - sizeTop, NewRoomPosition.y)
		elif NewRoomDirection == Vector2i(0, 1):
			EnemySpawnPos = Vector2i(NewRoomPosition.x, NewRoomPosition.y - sizeTop)
		elif NewRoomDirection == Vector2i(1, 0):
			EnemySpawnPos = Vector2i(NewRoomPosition.x + sizeTop, NewRoomPosition.y)
		else:
			EnemySpawnPos = Vector2i(NewRoomPosition.x, NewRoomPosition.y + sizeTop)
		
		if CreateJustDoor:
			GroundLayer.set_cell(NewDoorPosition, 0, Vector2i(0, 2))
			WallLayer.set_cell(NewDoorPosition, 0, NewDoorDirection)
			return
		
		if !NewRoomDirection == Vector2i.ZERO:
			arrayVector.append(EnemySpawnPos)
			GroundLayer.set_cell(NewDoorPosition, 0, Vector2i(0, 2))
			WallLayer.set_cell(NewDoorPosition, 0, NewDoorDirection)
			rooms += 1
			GenerateRoom(size, Vector2i(NewRoomPosition), NewRoomDirection)
	### Doors ###
