extends Node2D

func _ready() -> void:
	await get_tree().create_timer(20.0).timeout
	get_tree().quit()
