extends CharacterBody2D

const SPEED = 500.0

func _physics_process(delta: float) -> void:
	velocity = Vector2()
	
	if Input.is_key_pressed(KEY_W):
		velocity.y -= 1
	if Input.is_key_pressed(KEY_S):
		velocity.y += 1
		
	if Input.is_key_pressed(KEY_A):
		velocity.x -= 1
	if Input.is_key_pressed(KEY_D):
		velocity.x += 1
		
	velocity *= delta + SPEED

	move_and_slide()
