extends Sprite2D

#I have no clue how to do it in player script so this shall do for now
func _process(delta):
	var mouse_position = get_global_mouse_position()
	look_at(mouse_position)
