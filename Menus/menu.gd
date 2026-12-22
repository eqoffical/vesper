extends Control


func _ready() -> void:
	%PlayButton.pressed.connect(_on_play_pressed)
	%SettingsButton.pressed.connect(_on_settings_pressed)
	%AchievementsButton.pressed.connect(_on_achievements_pressed)
	%ExitButton.pressed.connect(_on_exit_pressed)

	UISounds.focus_silently(%PlayButton)

func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://Menus/save_screen.tscn")

func _on_settings_pressed() -> void:
	pass

func _on_achievements_pressed() -> void:
	pass

func _on_exit_pressed() -> void:
	get_tree().quit()
