extends Node2D

var sceneNode
var Player
var WeaponInfo

#### Debounce ###
var mousePressed = false
var reloadHold = false
#### Debounce ###

var weaponMuzzle
var bulletAsset

var muzzlePos
var flippedMuzzlePos

### Weapon Stats ###
var automatic = true
var shootDelay = 0.05
var currentDelay = 0;

var ammo = 0
var maxAmmo = 30
var mags = 0
var maxMags = 5

var reloadSpeed = 1.25
var reloadLeft = 0
### Weapon Stats ###

func _ready() -> void:
	Player = get_parent()
	WeaponInfo = Player.get_node("PlayerUI/WeaponInfo")
	var rootNode = get_tree().root
	sceneNode = rootNode.get_child(0)
	
	weaponMuzzle = get_node("Sprite2D/WeaponMuzzle")
	bulletAsset = preload("res://Bullet.tscn")
	
	muzzlePos = weaponMuzzle.position.y
	flippedMuzzlePos = muzzlePos * -1
	
	ammo = maxAmmo
	mags = maxMags

func _process(delta: float) -> void:
	var mouse_pos = get_global_mouse_position()
	
	FollowMouse(mouse_pos)
	
	DetectMouseClick()
	KeyFunctions()
	
	## Weapon Shoot Delay ##
	if automatic and currentDelay > 0:
		currentDelay -= delta
	elif !automatic:
		currentDelay = 0
	## Weapon Shoot Delay ##
	
	## Reloading ##
	if reloadLeft > 0:
		reloadLeft -= delta
		if reloadLeft <= 0:
			ammo = maxAmmo
	## Reloading ##
	
	UpdateUI()

func FollowMouse(mouse_pos: Vector2) -> void:
	rotation = 0
	look_at(mouse_pos)
	
	if rotation_degrees > -90 and rotation_degrees < 90:
		get_child(0).flip_v = false
		weaponMuzzle.position.y = muzzlePos
	else:
		get_child(0).flip_v = true
		weaponMuzzle.position.y = flippedMuzzlePos

func DetectMouseClick() -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and reloadLeft <= 0:
		if !mousePressed or (automatic and currentDelay <= 0):
			mousePressed = true
			Shoot()
			currentDelay = shootDelay
	
	if !Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		mousePressed = false

func KeyFunctions() -> void:
	if Input.is_key_pressed(KEY_R) and !reloadHold and reloadLeft <= 0 and mags > 0:
		reloadHold = true
		reloadLeft = reloadSpeed
		mags -= 1
		
	if !Input.is_key_pressed(KEY_R):
		reloadHold = false
		
func UpdateUI() -> void:
	var Ammo = WeaponInfo.get_node("Ammo")
	var Mags = WeaponInfo.get_node("Mags")
	var Name = WeaponInfo.get_node("Name")
	
	if ammo < 10:
		Ammo.text = "0" + str(ammo) + "/" + str(maxAmmo)
	else:
		Ammo.text = str(ammo) + "/" + str(maxAmmo)
		
	Mags.text = str(mags) + "/" + str(maxMags)
	
	if reloadLeft > 0:
		Name.text = "Reloading..."
	else:
		Name.text = "Weapon"

func Shoot() -> void:
	if ammo > 0:
		ammo -= 1
	else:
		return
		
	var bullet = bulletAsset.instantiate()
	bullet.global_position = weaponMuzzle.global_position
	bullet.rotation = rotation
	
	sceneNode.add_child(bullet)
