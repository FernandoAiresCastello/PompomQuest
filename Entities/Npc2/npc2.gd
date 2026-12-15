extends Area2D
class_name Npc2

@export_multiline var dialog: String = "Hello!"

@onready var speech: PanelContainer = $SpeechBubble
@onready var player: CharacterBody2D = %Player
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

var met_player: bool = false

func _ready() -> void:
	sprite.play()
	speech.hide()
	
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		speech.show_message(dialog)


func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		speech.hide_message()
