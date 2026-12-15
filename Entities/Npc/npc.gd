extends Area2D
class_name Npc

@export_multiline var dialog: String = "Hello!"
@export var is_chief: bool = false

@onready var speech: PanelContainer = $SpeechBubble
@onready var player: Player = %Player
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

var met_player: bool = false

func _ready() -> void:
	sprite.play()
	speech.hide()
	
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		if is_chief and player.met_all_pompoms():
			get_tree().change_scene_to_file("res://Levels/Ending/ending.tscn")
		else:
			speech.show_message(dialog)
			if not met_player:
				met_player = true
				player.meet_pompom()


func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		speech.hide_message()
