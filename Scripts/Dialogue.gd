extends ColorRect

var TextBox

var delay = 0

func _ready() -> void:
	TextBox = get_node("Background/Label")
	visible = false
	
func _process(delta: float) -> void:
	if delay < 0:
		visible = false
	else:
		delay -= delta

func DisplayText(message: String) -> void:
	visible = true
	TextBox.text = message
	delay = 5
