extends Node2D

var originalPos

func _ready() -> void:
	originalPos = position
	
var yPos = 0
var flipped

func _process(delta: float) -> void:
	var curPos = Vector2(position).rotated(rotation)
	var orgPos = originalPos.rotated(rotation)
	var endPos = Vector2(originalPos.x, originalPos.y - 250).rotated(rotation)
	var calculatedPos = orgPos - curPos
	
	#print(calculatedPos, endPos)

	if !flipped: position += Vector2(0, 1).rotated(rotation) * 10
	else: position -= Vector2(0, 1).rotated(rotation) * 10
	yPos += 10
	
	if yPos > 20 and yPos < 40:
		if !flipped: position += Vector2(0, 1).rotated(rotation) * 3
		else: position -= Vector2(0, 1).rotated(rotation) * 3
		
		yPos += 3
	if yPos > 40 and yPos < 150:
		if !flipped: position += Vector2(0, 1).rotated(rotation) * 5
		else: position -= Vector2(0, 1).rotated(rotation) * 5
		yPos += 5
	if yPos > 150:
		if !flipped: position += Vector2(0, 1).rotated(rotation) * 15
		else: position -= Vector2(0, 1).rotated(rotation) * 15
		yPos += 15
	if yPos > 200:
		set_script(null)
	
	#var yPos = originalPos.y - position.y
	#if yPos >= -150:
		#position = Vector2(position.x, position.y + 500 * delta)
	#elif yPos < -150:
		#set_script(null)
