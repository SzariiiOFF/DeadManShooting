extends Node

var SettingsMenu

func _ready() -> void:
	var sceneNode = get_tree().root.get_child(0)
	SettingsMenu = sceneNode.get_node("Settings")

func _onPlayPressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Game.tscn")

func _onSettingsPressed() -> void:
	SettingsMenu.visible = true

func _onQuitPressed() -> void:
	get_tree().quit()
