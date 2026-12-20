extends StaticBody2D

var kills = 0

func Reset() -> void:
	visible = true
	set_collision_layer_value(1, true)
	kills = 0

func Kill(bulletDirection: Vector2) -> void:
	kills += 1
	
	if kills >= 3:
		visible = false
		set_collision_layer_value(1, false)
		#queue_free()
