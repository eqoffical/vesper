extends Node2D


func _ready() -> void:
	$VBoxContainer/PlayButton.pressed.connect(_on_play_pressed)
	$VBoxContainer/ExitButton.pressed.connect(_on_exit_pressed)
	
	for button in $VBoxContainer.get_children():
		if button is Button:
			button.mouse_entered.connect(_play_hover)
			button.focus_entered.connect(_play_hover)
	
func _play_hover() -> void:
	$AudioStreamPlayer.play()

func _on_play_pressed() -> void:
	pass

func _on_exit_pressed() -> void:
	get_tree().quit()
