extends Area2D

@export_multiline var dialog: String = "Hello!"

@onready var speech: PanelContainer = $SpeechBubble

func _ready() -> void:
	$AnimatedSprite2D.play()
	speech.hide()

	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		speech.show_message(dialog)

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		speech.hide_message()
