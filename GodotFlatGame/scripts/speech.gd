extends PanelContainer

@onready var label = $Label

func show_message(message: String):
	label.text = message
	show()

func hide_message():
	hide()
