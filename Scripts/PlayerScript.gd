extends CharacterBody2D

var SPEED = 500.0

var ShiftPressed = false
var lastDirection = Vector2.ZERO

### Dashing ###
var queueDash = Vector2.ZERO
var dashTime = 0.25
var currentDashTime = 0
var dashStrenght = 1.5
var dashCooldown = 1
var currentDashCooldown = 0
### Dashing ###

func _process(delta: float) -> void:
	if Input.is_key_pressed(KEY_SHIFT) and !ShiftPressed:
		if (currentDashCooldown <= 0):
			ShiftPressed = true
			Dash()
			currentDashCooldown = dashCooldown
		
	if !Input.is_key_pressed(KEY_SHIFT):
		ShiftPressed = false
		
	if currentDashCooldown > 0:
		currentDashCooldown -= delta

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
	
	if velocity != Vector2.ZERO:
		lastDirection = velocity

	move_and_slide()
	
	velocity = Vector2.ZERO
	
	if currentDashTime > 0:
		velocity = queueDash
		currentDashTime -= delta
	else:
		queueDash = Vector2.ZERO
	
	move_and_slide()

func Dash() -> void:
	var dashDirection = lastDirection / (lastDirection / lastDirection)
	
	if is_nan(dashDirection.x):
		dashDirection.x = 0
	if is_nan(dashDirection.y):
		dashDirection.y = 0
		
	dashDirection *= dashStrenght
	currentDashTime = dashTime
	
	queueDash = dashDirection
