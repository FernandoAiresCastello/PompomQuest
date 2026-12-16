extends Node2D

@export var rotation_amount: float = 3.0
@export var rotation_speed: float = 2.0

var initial_rotation: float = 0.0

func _ready() -> void:
	initial_rotation = rotation


func _process(_delta: float) -> void:
	rotation = initial_rotation + deg_to_rad(rotation_amount) * sin(Time.get_ticks_msec() / 1000.0 * rotation_speed)
