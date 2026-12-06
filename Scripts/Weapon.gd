extends Node2D

var sceneNode

var mousePressed = false

var weaponMuzzle
var bulletAsset

func _ready() -> void:
	var rootNode = get_tree().root
	sceneNode = rootNode.get_child(0)
	
	weaponMuzzle = get_node("WeaponMuzzle")
	bulletAsset = preload("res://Bullet.tscn")

func _process(delta: float) -> void:
	var mouse_pos = get_global_mouse_position()
	
	FollowMouse(mouse_pos)
	DetectMouseClick()

func FollowMouse(mouse_pos: Vector2) -> void:
	rotation = 0
	look_at(mouse_pos)
	
	if rotation_degrees > -90 and rotation_degrees < 270:
		get_child(0).flip_v = false
	else:
		get_child(0).flip_v = true

func DetectMouseClick() -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and !mousePressed:
		mousePressed = true
		Shoot()
	
	if !Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		mousePressed = false


func Shoot() -> void:
	var bullet = bulletAsset.instantiate()
	bullet.global_position = weaponMuzzle.global_position
	bullet.rotation = rotation
	
	sceneNode.add_child(bullet)
