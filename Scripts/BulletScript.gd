extends Area2D

var lifeTime = 5
var bulletSpeed = 500
var bulletDamage = 1

func _process(delta: float) -> void:
	var move_vector = Vector2(bulletSpeed, 0).rotated(rotation)
	global_position += move_vector * delta * 2
	
	lifeTime -= delta
	
	if lifeTime <= 0:
		queue_free()
