extends Node

var SettingsMenu
var config = ConfigFile.new()

func _ready() -> void:
	var sceneNode = get_tree().root.get_child(0)
	SettingsMenu = sceneNode.get_node("Settings")

func _onPlayPressed() -> void:
	var settings = config.load("user://tutorial.cfg")
	
	if settings != OK:
		##get_tree().change_scene_to_file("res://Scenes/Tutorial.tscn")
		get_tree().change_scene_to_file("res://Scenes/Game.tscn")
	else:
		## Add asking for tutorial ##
		## Implemented the tutorial into main game as a hail mary to make it semi playable as its 5am
		get_tree().change_scene_to_file("res://Scenes/Game.tscn")

func _onSettingsPressed() -> void:
	SettingsMenu.visible = true

func _onQuitPressed() -> void:
	get_tree().quit()
