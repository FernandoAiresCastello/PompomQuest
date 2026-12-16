extends Node

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed:
		if event.keycode == KEY_F2:
			take_screenshot()

func take_screenshot() -> void:
	var image: Image = get_viewport().get_texture().get_image()
	image.save_png("user://screenshot.png")
	print("Screenshot saved in: %s" % OS.get_user_data_dir())
