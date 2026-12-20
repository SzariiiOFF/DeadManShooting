extends Node2D

var sceneNode
var player
var PlayerUI
var DialogueBox
var playerWeapon
var DummyHolder

var canDashDebounce = false
var wPressed = false
var sPressed = false
var aPressed = false
var dPressed = false

var wsadCooldown = 0

var wsadDebounce = false
var equipedWeapon = false
var weaponEquipTry = 0
var weaponEquipCooldown = -100

var lastWeaponName = ""
var killedWithBulletsDebounce = false
var killedWithMeeleDebounce = false
var ranOutOfAmmo = false
var ranOutOfAmmoDebounce = false
var reloadDebounce = false

var brokenDoorDebounce = false

var newDummies = false

func _ready() -> void:
	var rootNode = get_tree().root
	sceneNode = rootNode.get_child(0)
	player = sceneNode.get_node("Player")
	PlayerUI = player.get_node("PlayerUI")
	DialogueBox = PlayerUI.get_node("Dialogue")
	playerWeapon = player.get_node("Weapon")
	DummyHolder = sceneNode.get_node("DummyHolder")
	
	player.bleeding = false
	player.canDash = false
	playerWeapon.ChangeWeapon("None")
	PlayerUI.get_node("BloodMeter").visible = false
	PlayerUI.get_node("WeaponInfo").visible = false
	wsadCooldown = 5
	player.canPickupWeapon = false
	lastWeaponName = playerWeapon.weaponName
	playerWeapon.canShoot = false
	playerWeapon.canAttack = false

func _process(delta: float) -> void:
	## Tutorial ##
	if wsadCooldown > -100:
		if wsadCooldown < 0:
			if wPressed == false or sPressed == false or aPressed == false or dPressed == false:
				wsadCooldown = 15
				DialogueBox.QueueMessage("You know you can use WSAD to move...")
			else:
				return
		elif wPressed == true and sPressed == true and aPressed == true and dPressed == true and !wsadDebounce:
			wsadDebounce = true
			wsadCooldown = -100
			weaponEquipCooldown = 0
			player.canPickupWeapon = true
		else:
			if wsadCooldown > -100:
				wsadCooldown -= delta
			
	if !equipedWeapon and weaponEquipCooldown < 0 and weaponEquipCooldown > -100:
		if weaponEquipTry == 0:
			weaponEquipCooldown = 10
			DialogueBox.QueueMessage("Go equip the weapon in the top right corner of the room.")
		elif weaponEquipTry == 1:
			weaponEquipCooldown = 10
			DialogueBox.QueueMessage("There is a gun in the top right corner you can equip.")
		elif weaponEquipTry == 2:
			weaponEquipCooldown = 10
			DialogueBox.QueueMessage("Don't be shy you can grab it.")
		elif weaponEquipTry == 3:
			weaponEquipCooldown = 10
			DialogueBox.QueueMessage("You gonna play the game?")
		else:
			weaponEquipCooldown = 15
			DialogueBox.QueueMessage("There is a weapon in the corner.")
			
		weaponEquipTry += 1
	else:
		if weaponEquipCooldown > -100:
			weaponEquipCooldown -= delta
			
	if equipedWeapon and !canDashDebounce:
		canDashDebounce = true
		DialogueBox.QueueMessage("Now before we start shooting you can dash using Shift. And if you dash into a door you can break it.")
		player.canDash = true
	## Tutorial ##
	
	if lastWeaponName != playerWeapon.weaponName:
		equipedWeapon = true
		weaponEquipCooldown = -100
	lastWeaponName = playerWeapon.weaponName
	
	if player.DoorsBroken > 0 and !brokenDoorDebounce:
		brokenDoorDebounce = true
		DialogueBox.QueueMessage("Alright now shoot those dummies. [Left Mouse Button]")
		PlayerUI.get_node("WeaponInfo").visible = true
		playerWeapon.canShoot = true
		playerWeapon.canAttack = false
		player.canBreakDoors = false
	
	if playerWeapon.ammo <= 0:
		ranOutOfAmmo = true
		
	var visibleDummies = 0
		
	for dummyNumber in DummyHolder.get_child_count():
		var dummy = DummyHolder.get_child(dummyNumber)
		
		if !dummy.visible:
			visibleDummies += 1
			
			
	if visibleDummies >= DummyHolder.get_child_count():
		if !killedWithBulletsDebounce:
			killedWithBulletsDebounce = true
			DialogueBox.QueueMessage("Now kill them with a meele attack. [Right Mouse Button]")
			playerWeapon.canShoot = false
			playerWeapon.canAttack = true
			ResetDummies()
		elif !killedWithMeeleDebounce and newDummies:
			killedWithMeeleDebounce = true
			DialogueBox.QueueMessage("Awesome. Now you can go to the next room")
			playerWeapon.canShoot = true
			playerWeapon.canAttack = true
			player.canBreakDoors = true
			
	if ranOutOfAmmo and !ranOutOfAmmoDebounce:
		ranOutOfAmmoDebounce = true
		
		if killedWithBulletsDebounce:
			if !reloadDebounce:
				reloadDebounce = true
				DialogueBox.QueueMessage("You are out of ammo, press R to reload your weapon")
		else:
			DialogueBox.QueueMessage("Looks like you can't aim very well. [Press R to reload]")
	
	if Input.is_key_pressed(KEY_W):
		wPressed = true
	if Input.is_key_pressed(KEY_S):
		sPressed = true
		
	if Input.is_key_pressed(KEY_A):
		aPressed = true
	if Input.is_key_pressed(KEY_D):
		dPressed = true

func ResetDummies() -> void:
	for dummyNumber in DummyHolder.get_child_count():
		var dummy = DummyHolder.get_child(dummyNumber)
		dummy.Reset()
		
	newDummies = true


func _endTutorial(body: Node2D) -> void:
	if body.name == "Player":
		var config = ConfigFile.new()
		var settings = config.save("user://tutorial.cfg")
		get_tree().change_scene_to_file("res://Scenes/Game.tscn")
