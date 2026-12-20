extends ColorRect

var TextBox
var SpaceDebounce = false

var MessageQueue = []

func _ready() -> void:
	TextBox = get_node("Background/Label")
	visible = false
	
func _process(delta: float) -> void:
	if MessageQueue.size() > 0:
		TextBox.text = MessageQueue[0]
		DisplayText()

	if visible == true:
		if Input.is_key_pressed(KEY_SPACE) and !SpaceDebounce:
			SpaceDebounce = true
			HideText()
			
	if Input.is_key_pressed(KEY_SPACE):
		SpaceDebounce = true
	else:
		SpaceDebounce = false

func DisplayText() -> void:
	visible = true

func QueueMessage(message: String) -> void:
	MessageQueue.append(message)
	
func HideText() -> void:
	visible = false
	MessageQueue.pop_front()
