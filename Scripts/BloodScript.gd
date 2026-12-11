extends Node2D

var endScale

func _ready() -> void:
	endScale = scale * 1.3

func _process(delta: float) -> void:
	if scale.x < endScale.x:
		scale *= 1.001
	else:
		set_script(null)
