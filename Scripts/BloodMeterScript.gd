extends ColorRect

var MaxSeconds = 60
var Seconds

func _ready() -> void:
	Seconds = MaxSeconds

func _process(delta: float) -> void:
	Seconds -= delta
	
	size.y = remap(Seconds, 60, 0, 500, 0)
