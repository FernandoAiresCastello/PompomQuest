extends CharacterBody2D
class_name Player

@export var max_speed: float = 100.0
@export var acceleration: float = 800.0
@export var deceleration: float = 1500.0

@onready var camera: Camera2D = $Camera2D
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var pompom_counter: Label = %PompomCounter
@onready var final_label: Label = %FinalLabel

var pompoms_met: int = 0
@onready var pompoms_count: int = get_tree().get_nodes_in_group("pompom").size();

func _ready() -> void:
	$AnimatedSprite2D.play()


func meet_pompom() -> void:
	pompoms_met += 1
	update_pompom_counter()


func met_all_pompoms() -> bool:
	return pompoms_met == pompoms_count

	
func update_pompom_counter() -> void:
	pompom_counter.show()
	pompom_counter.text = "%d/%d" % [pompoms_met, pompoms_count]
	if met_all_pompoms():
		final_label.show()

	
func _physics_process(delta: float) -> void:
	var direction: Vector2 = Input.get_vector(
		"ui_left", "ui_right",
		"ui_up", "ui_down"
	)

	if direction != Vector2.ZERO:
		velocity = velocity.move_toward(
			direction * max_speed,
			acceleration * delta
		)
	else:
		velocity = velocity.move_toward(
			Vector2.ZERO,
			deceleration * delta
		)

	move_and_slide()
	
	if camera != null:
		keep_within_camera_limits()
	

func keep_within_camera_limits() -> void:
	var half_size: Vector2 = get_sprite_half_size()

	position.x = clampf(
		position.x,
		camera.limit_left + half_size.x,
		camera.limit_right - half_size.x
	)

	position.y = clampf(
		position.y,
		camera.limit_top + half_size.y,
		camera.limit_bottom - half_size.y
	)


func get_sprite_half_size() -> Vector2:
	var frames: SpriteFrames = sprite.sprite_frames
	var max_size: Vector2 = Vector2.ZERO

	for i in frames.get_frame_count(sprite.animation):
		var size: Vector2 = frames.get_frame_texture(sprite.animation, i).get_size()
		max_size.x = maxf(max_size.x, size.x)
		max_size.y = maxf(max_size.y, size.y)

	return max_size * sprite.scale / 2.0
