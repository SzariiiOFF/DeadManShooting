extends Line2D

const max_points: int = 10

func _process(delta: float) -> void:
	add_point(get_parent().global_position)
