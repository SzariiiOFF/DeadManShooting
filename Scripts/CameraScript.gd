extends Camera2D


var LimitLeft
var LimitTop
var LimitRight
var LimitBottom

func _ready() -> void:
	SetCameraLimit()

func SetCameraLimit() -> void:
	var rootNode = get_tree().root
	var sceneNode = rootNode.get_child(0)
	var map = sceneNode.get_node("MapOld")
	
	var LimitLeftNode = map.get_node("LimitLeft")
	var LimitTopNode = map.get_node("LimitTop")
	var LimitRightNode = map.get_node("LimitRight")
	var LimitBottomNode = map.get_node("LimitBottom")
	
	limit_left = LimitLeftNode.global_position.x
	limit_right = LimitRightNode.global_position.x
	
	limit_top = LimitTopNode.global_position.y
	limit_bottom = LimitBottomNode.global_position.y
