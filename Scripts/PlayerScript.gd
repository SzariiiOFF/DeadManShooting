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

### Tutorial ###
var bleeding = true
var dashing = true
var canPickupWeapon = true

var wPressed = false
var sPressed = false
var aPressed = false
var dPressed = false

var wsadCooldown = 0
### Tutorial ###

func _ready() -> void:
	var rootNode = get_tree().root
	sceneNode = rootNode.get_child(0)
	PlayerUI = get_node("PlayerUI")
	DialogueBox = PlayerUI.get_node("Dialogue")
	Random = RandomNumberGenerator.new()
	PlayerSprite = get_node("Sprite2D")
	
	get_node("Weapon").ChangeWeapon("Weapon4")
	
	if sceneNode.name == "Tutorial":
		bleeding = false
		dashing = false
		get_node("Weapon").ChangeWeapon("None")
		PlayerUI.get_node("BloodMeter").visible = false
		PlayerUI.get_node("WeaponInfo").visible = false
		wsadCooldown = 5
		canPickupWeapon = false
	else:
		wsadCooldown = -100
		

var wsadDebounce = false
var equipedWeapon = false
var weaponEquipTry = 0
var weaponEquipCooldown = -100

func _process(delta: float) -> void:
	## Bleeding ##
	if currentBloodDelay <= 0 and bleeding:
		PlayerBleed()
		currentBloodDelay = bloodDelay
	else:
		currentBloodDelay -= delta
	## Bleeding ##

	## Dashing ##
	if Input.is_key_pressed(KEY_SHIFT) and !ShiftPressed and dashing:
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
	
	## Tutorial ##
	if wsadCooldown > -100:
		if wsadCooldown < 0:
			if wPressed == false or sPressed == false or aPressed == false or dPressed == false:
				wsadCooldown = 15
				DialogueBox.DisplayText("You know you can use WSAD to move...")
			else:
				return
		elif wPressed == true and sPressed == true and aPressed == true and dPressed == true and !wsadDebounce:
			wsadDebounce = true
			wsadCooldown = -100
			weaponEquipCooldown = 0
			canPickupWeapon = true
			dashing = true
		else:
			if wsadCooldown > -100:
				wsadCooldown -= delta
			
	if !equipedWeapon and weaponEquipCooldown < 0 and weaponEquipCooldown > -100:
		if weaponEquipTry == 0:
			weaponEquipCooldown = 10
			DialogueBox.DisplayText("Go equip the weapon in the top right corner of the room.")
		elif weaponEquipTry == 1:
			weaponEquipCooldown = 10
			DialogueBox.DisplayText("There is a gun in the top right corner you can equip.")
		elif weaponEquipTry == 2:
			weaponEquipCooldown = 10
			DialogueBox.DisplayText("Don't be shy you can grab it.")
		elif weaponEquipTry == 3:
			weaponEquipCooldown = 10
			DialogueBox.DisplayText("You gonna play the game?")
		else:
			weaponEquipCooldown = 15
			DialogueBox.DisplayText("There is a weapon in the corner.")
			
		weaponEquipTry += 1
	else:
		if weaponEquipCooldown > -100:
			weaponEquipCooldown -= delta
			
	if equipedWeapon and !canDashDebounce:
		canDashDebounce = true
		DialogueBox.DisplayText("Now before we start shooting you can dash using Shift. And if you dash into a door you can break it.")
	## Tutorial ##

var canDashDebounce = false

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
		equipedWeapon = true
		weaponEquipCooldown = -100
	
	if !Input.is_key_pressed(KEY_E):
		eKeyDebounce = false

func _physics_process(delta: float) -> void:
	velocity = Vector2()
	
	if Input.is_key_pressed(KEY_W):
		wPressed = true
		velocity.y -= 1
	if Input.is_key_pressed(KEY_S):
		sPressed = true
		velocity.y += 1
		
	if Input.is_key_pressed(KEY_A):
		aPressed = true
		velocity.x -= 1
	if Input.is_key_pressed(KEY_D):
		dPressed = true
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
