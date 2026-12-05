extends Node

var SettingsMenu

func _ready() -> void:
	var sceneNode = get_tree().root.get_child(0)
	SettingsMenu = sceneNode.get_node("Settings")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _onPlayPressed() -> void:
	pass # Replace with function body.


func _onSettingsPressed() -> void:
	SettingsMenu.visible = true


func _onQuitPressed() -> void:
	get_tree().quit()
