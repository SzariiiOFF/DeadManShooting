extends StaticBody2D

var kills = 0

func Kill(bulletDirection: Vector2) -> void:
	kills += 1
	
	if kills >= 3:
		queue_free()
