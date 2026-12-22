extends Control

func _ready() -> void:
	for i in 3:
		var slot: Button = $HBoxContainer.get_child(i)
		slot.pressed.connect(_on_slot_pressed.bind(i + 1))
	
	%BackToMenuButton.pressed.connect(_on_back_pressed)

	UISounds.focus_silently($HBoxContainer/Save1)

func _on_slot_pressed(slot: int) -> void:
	print("Slot ", slot, " pressed")

func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://Menus/menu.tscn")
