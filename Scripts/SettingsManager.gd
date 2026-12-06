extends Node

var config = ConfigFile.new()

var resolutions: Array[Vector2i] = [
	Vector2i(3840, 2160), # 4K
	Vector2i(2560, 1440), # 2K
	Vector2i(1920, 1080), # Full HD
	Vector2i(1600, 900), # HD Plus
	Vector2i(1280, 720), # HD
]

var SettingsNode

var ResolutionDropdown
var WindowModeDropdown

func _ready() -> void:
	SettingsNode = get_parent()
	ResolutionDropdown = SettingsNode.get_node("ResolutionDropdown")
	WindowModeDropdown = SettingsNode.get_node("WindowModeDropdown")
	
	SetupResolution()
	LoadSettings()

func LoadSettings() -> void:
	var screenSize = DisplayServer.screen_get_size()
	var settings = config.load("user://settings.cfg")
	
	if settings != OK:
		print("File was not loaded")
		
		var lastRes
		
		for res in resolutions:
			if DisplayServer.screen_get_size().x >= res.x:
				lastRes = res
		DisplayServer.window_set_size(lastRes)
		
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		var resolution = config.get_value("Window", "resolution", screenSize)
		DisplayServer.window_set_size(resolution)
		
		var windowMode = config.get_value("Window", "windowMode", 3)
		
		if windowMode == 0:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED) # Windowed
		elif windowMode == 3:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN) # Borderless
		elif windowMode == 4:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN) # Fullscreen

func SetupResolution() -> void:
	ResolutionDropdown.selected = -1
	
	for resolution in resolutions:
		if DisplayServer.screen_get_size().x >= resolution.x:
			ResolutionDropdown.add_item(str(resolution))
			
	for resolution in range(ResolutionDropdown.item_count):
		if str(DisplayServer.window_get_size()) == ResolutionDropdown.get_item_text(resolution):
			ResolutionDropdown.selected = resolution
			
func _onResolutionDropdownItemSelected(index: int) -> void:
	for resolution in resolutions:
		if str(resolution) == ResolutionDropdown.get_item_text(index):
			DisplayServer.window_set_size(resolution)

func _onWindowModeDropdownItemSelected(index: int) -> void:
	if index == 0:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED) # Windowed
	elif index == 1:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN) # Borderless
	elif index == 2:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN) # Fullscreen

func saveSettings() -> void:
	# SAVE SETTINGS #
	config.set_value("Window", "windowMode", DisplayServer.window_get_mode())
	config.set_value("Window", "resolution", DisplayServer.window_get_size())
	
	print(DisplayServer.window_get_mode())
	print(DisplayServer.window_get_size())
		
	config.save("user://settings.cfg")
	# SAVE SETTINGS #

func _process(delta: float) -> void:
	if Input.is_key_pressed(KEY_ESCAPE) and SettingsNode.visible:
		SettingsNode.visible = false
		saveSettings()
