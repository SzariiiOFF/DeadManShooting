extends CanvasLayer

var InformationLable

func _ready() -> void:
	InformationLable = get_node("Informations")
	
func DisplayInfo(message: String) -> void:
	InformationLable.text = message
	InformationLable.visible = true
	await get_tree().create_timer(1).timeout
	InformationLable.visible = false
