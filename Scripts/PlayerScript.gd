extends CharacterBody2D

var SPEED = 750.0

var ShiftPressed = false
var lastDirection = Vector2.ZERO

### Dashing ###
var queueDash = Vector2.ZERO
var dashTime = 0.25
var currentDashTime = 0
var dashStrenght = 1.5
var dashCooldown = 0.5
var currentDashCooldown = 0
### Dashing ###

var bloodDecal1 = preload("res://Sprites/Blood1.png")
var bloodDecal2 = preload("res://Sprites/Blood2.png")
var bloodScript = preload("res://Scripts/BloodScript.gd")
var sceneNode
var Random
var bloodDelay = 0.15
var currentBloodDelay = 0

var PlayerUI
var DialogueBox
var PlayerSprite

var eKeyDebounce = false

var bleeding = true
var canDash = true
var canPickupWeapon = true
var canBreakDoors = true

var DoorsBroken = 0

func _ready() -> void:
	var rootNode = get_tree().root
	sceneNode = rootNode.get_child(0)
	PlayerUI = get_node("PlayerUI")
	DialogueBox = PlayerUI.get_node("Dialogue")
	Random = RandomNumberGenerator.new()
	PlayerSprite = get_node("Sprite2D")
	
	get_node("Weapon").ChangeWeapon("Weapon4")
		

func _process(delta: float) -> void:
	## Bleeding ##
	if currentBloodDelay <= 0 and bleeding:
		PlayerBleed()
		currentBloodDelay = bloodDelay
	else:
		currentBloodDelay -= delta
	## Bleeding ##

	## Dashing ##
	if Input.is_key_pressed(KEY_SHIFT) and !ShiftPressed and canDash:
		if (currentDashCooldown <= 0):
			ShiftPressed = true
			Dash()
			currentDashCooldown = dashCooldown
		
	if !Input.is_key_pressed(KEY_SHIFT):
		ShiftPressed = false
		
	if currentDashCooldown > 0:
		currentDashCooldown -= delta
	## Dashing ##
	
	## Look At Mouse Sprite ##
	PlayerSprite.look_at(get_global_mouse_position())
	## Look At Mouse Sprite ##

### Bleeding ###
func PlayerBleed() -> void:
	var blood = Sprite2D.new()
	
	if Random.randi_range(0, 1) == 1:
		blood.texture = bloodDecal1
	else:
		blood.texture = bloodDecal2
		blood.set_script(bloodScript)
	
	blood.global_position = global_position
	blood.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	
	var randomScale = Random.randf_range(0.75, 1.1)
	blood.scale = Vector2(3.5, 3.5) * randomScale
	
	blood.z_index = -9
	
	sceneNode.add_child(blood)
### Bleeding ###

func WeaponPickup(weaponPickup: Node2D) -> void:
	if Input.is_key_pressed(KEY_E) and !eKeyDebounce and canPickupWeapon:
		eKeyDebounce = true
		get_node("Weapon").ChangeWeapon(weaponPickup.weaponName)
		weaponPickup.DestroyWeapon()
	
	if !Input.is_key_pressed(KEY_E):
		eKeyDebounce = false

func _physics_process(delta: float) -> void:
	velocity = Vector2()
	
	if Input.is_key_pressed(KEY_W):
		velocity.y -= 1
	if Input.is_key_pressed(KEY_S):
		velocity.y += 1
		
	if Input.is_key_pressed(KEY_A):
		velocity.x -= 1
	if Input.is_key_pressed(KEY_D):
		velocity.x += 1
		
	velocity *= delta + SPEED
	
	if velocity != Vector2.ZERO:
		lastDirection = velocity

	move_and_slide()
	
	velocity = Vector2.ZERO
	
	if currentDashTime > 0:
		velocity = queueDash
		currentDashTime -= delta
	else:
		queueDash = Vector2.ZERO
	
	move_and_slide()

func Dash() -> void:
	var dashDirection = lastDirection / (lastDirection / lastDirection)
	
	if is_nan(dashDirection.x):
		dashDirection.x = 0
	if is_nan(dashDirection.y):
		dashDirection.y = 0
		
	dashDirection *= dashStrenght
	currentDashTime = dashTime
	
	queueDash = dashDirection
