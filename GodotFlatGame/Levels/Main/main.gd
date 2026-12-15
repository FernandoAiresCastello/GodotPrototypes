extends Node2D

func _ready() -> void:
	$AudioStreamPlayer2D.play()


func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE:
		get_tree().quit()
