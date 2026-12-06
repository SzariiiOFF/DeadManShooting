extends Sprite2D
#its 3am FUUUUUUUUUUUUUUUUCK
#mouse tracking
func _process(delta):
	var mouse_position = get_global_mouse_position()
	look_at(mouse_position)

#shooting, unfinished
func _input(event):
	if event is InputEventMouseButton:
		print("Mouse Click/Unclick at: ", event.position)
