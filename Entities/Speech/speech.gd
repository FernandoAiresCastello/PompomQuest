extends PanelContainer

@onready var label: Label = $Label

func show_message(message: String) -> void:
	label.text = message
	show()

func hide_message() -> void:
	hide()
