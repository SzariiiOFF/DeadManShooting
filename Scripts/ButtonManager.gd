extends Node

var sceneNode
var SettingsMenu
var config = ConfigFile.new()

func _ready() -> void:
	sceneNode = get_tree().root.get_child(0)
	SettingsMenu = sceneNode.get_node("Settings")

func _onPlayPressed() -> void:
	var settings = config.load("user://tutorial.cfg")
	
	sceneNode.get_node("QuickTutorial").visible = true
	
	return ## Added return so it doesn't proceed to loading scene
	
	if settings != OK:
		get_tree().change_scene_to_file("res://Scenes/Tutorial.tscn")
	else:
		## Add asking for tutorial ##
		get_tree().change_scene_to_file("res://Scenes/Game.tscn")

func _onSettingsPressed() -> void:
	SettingsMenu.visible = true

func _onQuitPressed() -> void:
	get_tree().quit()


func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Game.tscn")
