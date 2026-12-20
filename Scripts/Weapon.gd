extends Node2D

var sceneNode
var Player
var WeaponInfo

#### Debounce ###
var mousePressed = false
var reloadHold = false
#### Debounce ###

var weaponSprite
var weaponMuzzle
var casingEject
var bulletAsset

var muzzlePos
var flippedMuzzlePos
var casingEjectPos
var flippedCasingEjectPos
var weaponPos

### Weapon Stats ###
var weaponName = "None"

var automatic = true
var shootDelay = 0.05
var currentDelay = 0;

var ammo = 0
var maxAmmo = 30
var mags = 0
var maxMags = 5

var weaponPenetration = 1

var reloadSpeed = 1.25
var reloadLeft = 0
### Weapon Stats ###

## Temporary Weapon Changing ##
var number = 1
var tabDebounce = false
## Temporary Weapon Changing ##

var MuzzleCollision
var MuzzleCollision2
var WeaponBodyCollision

var attackArea

var reloadSfx
var shootingSfx

var canShoot = true
var canAttack = true

func _ready() -> void:
	Player = get_parent()
	WeaponInfo = Player.get_node("PlayerUI/WeaponInfo")
	var rootNode = get_tree().root
	sceneNode = rootNode.get_child(0)
	
	weaponSprite = get_node("Sprite")
	weaponMuzzle = weaponSprite.get_node("WeaponMuzzle")
	casingEject = weaponSprite.get_node("CasingEject")
	bulletAsset = preload("res://Bullet.tscn")
	
	ammo = maxAmmo
	mags = maxMags
	
	weaponPos = weaponSprite.position
	MuzzleCollision = weaponMuzzle.get_node("Area2D")
	MuzzleCollision2 = weaponMuzzle.get_node("MuzzleArea")
	WeaponBodyCollision = weaponMuzzle.get_node("BodyArea")
	
	attackArea = get_node("AttackArea")
	
	reloadSfx = get_node("AudioStreamPlayer2D")
	shootingSfx = get_node("AudioStreamPlayer2D2")

func _process(delta: float) -> void:
	if !visible: return
	
	var mouse_pos = get_global_mouse_position()
	
	FollowMouse(mouse_pos)
	
	DetectMouseClick()
	KeyFunctions()
	
	WeaponWallDetection()
	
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
	
func WeaponWallDetection() -> void:
	if MuzzleCollision2.get_overlapping_bodies().size() > 0:
		for body in MuzzleCollision2.get_overlapping_bodies():
			if body.name != "Player":
				if weaponSprite.position.x > -50:
					weaponSprite.position.x -= 10.5
	elif WeaponBodyCollision.get_overlapping_bodies().size() > 0:
		for body in WeaponBodyCollision.get_overlapping_bodies():
			if body.name != "Player":
				if weaponSprite.position.x > -50:
					weaponSprite.position.x -= 10.5
	else:
		if weaponSprite.position.x < weaponPos.x and !MuzzleCollision.get_overlapping_bodies().size() > 0:
				weaponSprite.position.x += 7.5
				
func ChangeWeapon(newWeaponName: String) -> void:
	visible = true
	muzzlePos = Vector2.ZERO
	casingEjectPos = Vector2.ZERO
	
	if newWeaponName == "Weapon1":
		weaponSprite.texture = load("res://Sprites/Weapon1.png")
		weaponSprite.flip_h = false
		weaponSprite.scale = Vector2(5, 5)
		muzzlePos = Vector2(16, -2.5)
		casingEjectPos = Vector2(7.5, -5)
		## Weapon Stats ##
		automatic = true
		maxAmmo = 30
		maxMags = 3
		weaponPenetration = 1
		## Weapon Stats ##
	elif newWeaponName == "Weapon2":
		weaponSprite.texture = load("res://Sprites/Weapon2.png")
		weaponSprite.flip_h = false
		muzzlePos = Vector2(32, -3.5)
		weaponSprite.scale = Vector2(3, 3)
		casingEjectPos = Vector2(7.5, -5)
		## Weapon Stats ##
		automatic = true
		maxAmmo = 30
		maxMags = 3
		weaponPenetration = 1
		## Weapon Stats ##
	elif newWeaponName == "Weapon3":
		weaponSprite.texture = load("res://Sprites/Weapon3_01.png")
		weaponSprite.flip_h = false
		muzzlePos = Vector2(32, -3.5)
		weaponSprite.scale = Vector2(3, 3)
		casingEjectPos = Vector2(7.5, -5)
		## Weapon Stats ##
		automatic = true
		maxAmmo = 30
		maxMags = 3
		weaponPenetration = 1
		## Weapon Stats ##
	elif newWeaponName == "Weapon4":
		weaponSprite.texture = load("res://Sprites/Weapon4.png")
		weaponSprite.flip_h = true
		muzzlePos = Vector2(15.0, -9)
		weaponSprite.scale = Vector2(3, 3)
		casingEjectPos = Vector2(-5, -10)
		## Weapon Stats ##
		automatic = false
		maxAmmo = 15
		maxMags = 3
		weaponPenetration = 0
		## Weapon Stats ##
	elif newWeaponName == "None":
		visible = false
		
	weaponName = newWeaponName
	mags = maxMags
	ammo = maxAmmo
		
	flippedMuzzlePos = Vector2(muzzlePos.x, muzzlePos.y * -1)
	flippedCasingEjectPos = Vector2(casingEjectPos.x, casingEjectPos.y * -1)

func FollowMouse(mouse_pos: Vector2) -> void:
	rotation = 0
	look_at(mouse_pos)
	
	if weaponName == "None": return
	
	if rotation_degrees > -90 and rotation_degrees < 90:
		get_child(0).flip_v = false
		weaponMuzzle.position = muzzlePos
	else:
		get_child(0).flip_v = true
		weaponMuzzle.position = flippedMuzzlePos
		
var rightMouseClick = false
var rightClickCooldown = 1
var currentRightClickCooldown = 0

func DetectMouseClick() -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and reloadLeft <= 0:
		if !mousePressed or (automatic and currentDelay <= 0):
			mousePressed = true
			Shoot()
			currentDelay = shootDelay
	
	if !Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		mousePressed = false
		
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
		if !rightMouseClick or currentRightClickCooldown <= 0:
			rightMouseClick = true
			Attack()
			currentRightClickCooldown = rightClickCooldown
			
	if !Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
		rightMouseClick = false
	
var magAsset = preload("res://WeaponMag.tscn")

func KeyFunctions() -> void:
	if Input.is_key_pressed(KEY_R) and !reloadHold and reloadLeft <= 0:
		Reload()
		
	if !Input.is_key_pressed(KEY_R):
		reloadHold = false

func Reload() -> void:
	if !canShoot: return
	
	if mags > 0:
		reloadHold = true
		reloadLeft = reloadSpeed
		mags -= 1
		reloadSfx.play()
			
		var emptyMag = magAsset.instantiate()
		emptyMag.global_position = weaponSprite.get_node("CasingEject").global_position
		emptyMag.rotation = rotation
		if weaponSprite.flip_v == true:
			emptyMag.flipped = true
		else:
			emptyMag.flipped = false
			
		sceneNode.add_child(emptyMag)
		## Add mags dropping ##
	else:
		Player.get_node("PlayerUI").DisplayInfo("NO MAGS")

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
		
func Attack() -> void:
	if !canAttack: return
	
	weaponSprite.rotation -= 90
	await get_tree().create_timer(0.25).timeout
	weaponSprite.rotation += 90
	for body in attackArea.get_overlapping_bodies():
		if body.has_meta("Enemy"):
			body.Kill(Vector2.ONE.rotated(rotation).normalized())

var bulletCasingAsset = preload("res://BulletCasing.tscn")

func Shoot() -> void:
	if !canShoot: return
	if ammo > 0:
		ammo -= 1
		shootingSfx.play()
	else:
		Player.get_node("PlayerUI").DisplayInfo("NO AMMO")
		return
		
	var bullet = bulletAsset.instantiate()
	bullet.global_position = weaponMuzzle.global_position
	bullet.rotation = rotation
	bullet.penetration = weaponPenetration
	
	sceneNode.add_child(bullet)
	
	## Bullet casing droping ##
	var bulletCasing = bulletCasingAsset.instantiate()
	bulletCasing.global_position = weaponSprite.get_node("CasingEject").global_position
	bulletCasing.rotation = rotation
	if weaponSprite.flip_v == true:
		bulletCasing.flipped = true
	else:
		bulletCasing.flipped = false
	
	sceneNode.add_child(bulletCasing)
	## Bullet casing droping ##
	
