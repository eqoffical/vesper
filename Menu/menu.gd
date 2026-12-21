extends Control


func _ready() -> void:
	$VBoxContainer/PlayButton.pressed.connect(_on_play_pressed)
	$VBoxContainer/SettingsButton.pressed.connect(_on_settings_pressed)
	$VBoxContainer/AchievementsButton.pressed.connect(_on_achievements_pressed)
	$VBoxContainer/ExitButton.pressed.connect(_on_exit_pressed)
	
	for button in $VBoxContainer.get_children():
		if button is Button:
			button.mouse_entered.connect(_play_hover)
			button.focus_entered.connect(_play_hover)
	
func _play_hover() -> void:
	$AudioStreamPlayer.play()

func _on_play_pressed() -> void:
	pass

func _on_settings_pressed() -> void:
	pass

func _on_achievements_pressed() -> void:
	pass

func _on_exit_pressed() -> void:
	get_tree().quit()
