extends Node

var _hover_player := AudioStreamPlayer.new()
var _silent := false

func _enter_tree() -> void:
	get_tree().node_added.connect(_on_node_added)

func _ready() -> void:
	_hover_player.stream = preload("res://Assets/Sounds/hover.mp3")
	add_child(_hover_player)

func _on_node_added(node: Node) -> void:
	var button := node as BaseButton
	if button == null or button.focus_entered.is_connected(_on_focus):
		return
	button.mouse_entered.connect(_on_mouse_entered.bind(button))
	button.focus_entered.connect(_on_focus)

func _on_mouse_entered(button: BaseButton) -> void:
	if button.has_focus() or button.focus_mode == Control.FOCUS_NONE:
		_on_focus()
	else:
		button.grab_focus()

func _on_focus() -> void:
	if not _silent:
		_hover_player.play()

# Focus a button without the click sound (for when a screen opens)
func focus_silently(control: Control) -> void:
	_silent = true
	control.grab_focus()
	_silent = false
