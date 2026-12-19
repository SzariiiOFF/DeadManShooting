extends CharacterBody2D

var Player

var DetectionArea
var Raycast

var SawPlayer = false
var LastSeenPosition

var Speed = 500

var navigationAgent

var bloodDecal1 = preload("res://Sprites/Blood1.png")
var bloodDecal2 = preload("res://Sprites/Blood2.png")
var bloodScript = preload("res://Scripts/BloodScript.gd")
var corpse = preload("res://Sprites/enemies/Enemy1dead.png")
var BloodDecalNode

var EnemySprite

var Random

var killed = false

func _ready() -> void:
	Random = RandomNumberGenerator.new()
	
	var rootNode = get_tree().root
	var sceneNode = rootNode.get_child(0)
	BloodDecalNode = sceneNode.get_node("BloodDecal")
	
	Player = sceneNode.get_node("Player")
	navigationAgent = get_node("NavigationAgent2D")
	
	DetectionArea = get_node("DetectionArea")
	Raycast = get_node("Vision")
	EnemySprite = get_node("Sprite2D")
	
func _process(delta: float) -> void:
	if killed: return
	
	Raycast.target_position = Player.global_position - global_position
	
	if LastSeenPosition:
		navigationAgent.target_position = LastSeenPosition
	
	if Raycast.is_colliding():
		for body in DetectionArea.get_overlapping_bodies():
			if Raycast.get_collider().name == "Player":
				#print("Can See")
				SawPlayer = true
				LastSeenPosition = Player.global_position
				
	if SawPlayer:
		EnemySprite.look_at(navigationAgent.get_next_path_position())
		DetectionArea.get_node("CollisionShape2D").shape.radius = 1000
		
func Kill(bulletDirection: Vector2) -> void:
	if killed: return
	killed = true
	set_meta("Killed", true)

	EnemySprite.texture = corpse
	EnemySprite.z_index = -1
	DetectionArea.queue_free()
	Raycast.queue_free()
	navigationAgent.queue_free()
	get_node("CollisionShape2D").queue_free()
	
	var blood = Sprite2D.new()
	blood.texture = bloodDecal2
		
	blood.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	blood.global_position = global_position
	
	var randomScale = Random.randf_range(0.85, 1.25)
	blood.scale = Vector2(4, 4) * randomScale
	
	blood.z_index = -9
	blood.set_script(bloodScript)
	BloodDecalNode.add_child(blood)
	
	for i in range(3):
		i += 1
		var smallBlood = Sprite2D.new()
		smallBlood.texture = bloodDecal1
		smallBlood.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		randomScale = Random.randf_range(0.85, 1.25)
		smallBlood.scale = Vector2(4.5, 4.5) * randomScale
		
		smallBlood.z_index = -9
		bulletDirection.x *= Random.randf_range(0.95, 1.15)
		bulletDirection.y *= Random.randf_range(0.95, 1.15)
		var newBulletDirection = bulletDirection * (i * 75)
		smallBlood.global_position = BloodDecalNode.to_global(Vector2(position.x + newBulletDirection.x, position.y + newBulletDirection.y))
		
		var collisionCheck = Area2D.new()
		var areaCollider = CollisionShape2D.new()
		areaCollider.shape = CircleShape2D.new()
		areaCollider.shape.radius = 15
		
		collisionCheck.global_position = BloodDecalNode.to_global(Vector2(position.x + newBulletDirection.x, position.y + newBulletDirection.y))
		collisionCheck.set_script(load("res://Scripts/Test.gd"))
		
		BloodDecalNode.add_child(collisionCheck)
		collisionCheck.add_child(areaCollider)
		
		await get_tree().create_timer(0.025).timeout
		
		if (collisionCheck.get_overlapping_bodies().size() <= 0):
			BloodDecalNode.add_child(smallBlood)
		else:
			break
	
	set_script(null)

var tes = 3
		
func _physics_process(delta: float) -> void:
	#if tes > 0: tes -= delta; return
	
	if killed: return
	
	velocity = Vector2.ZERO
	var direction = to_local(navigationAgent.get_next_path_position()).normalized()
	velocity = direction * Speed
	
	move_and_slide()
