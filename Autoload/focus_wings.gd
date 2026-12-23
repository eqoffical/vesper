extends CanvasLayer
# Shows a wing on each side of the text of whichever menu button has focus.
# Hovering a button gives it focus (see ui_sounds.gd), so this covers mouse,
# keyboard and gamepad alike, in every scene.
#
# Buttons with a theme type variation (e.g. the SaveSlot tiles) are skipped:
# they have their own highlight.

const WING := preload("res://Assets/Sprites/left-wing.png")  # change to your image's path
const GAP := 6.0
const WING_SCALE := 1.0

var _left := TextureRect.new()
var _right := TextureRect.new()

func _ready() -> void:
	layer = 10  # draw above normal scene UI
	_right.flip_h = true  # mirror of the left wing
	for wing: TextureRect in [_left, _right]:
		wing.texture = WING
		wing.expand_mode = TextureRect.EXPAND_IGNORE_SIZE  # allow resizing
		wing.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		wing.mouse_filter = Control.MOUSE_FILTER_IGNORE  # never block clicks
		wing.visible = false
		add_child(wing)

func _process(_delta: float) -> void:
	var button := get_viewport().gui_get_focus_owner() as BaseButton  # includes TextureButton
	var show_wings := button != null \
		and button.is_visible_in_tree() \
		and button.theme_type_variation == &""
	_left.visible = show_wings
	_right.visible = show_wings
	if show_wings:
		_place(button)

func _place(button: BaseButton) -> void:
	# Button rectangle in screen space
	var xform := button.get_global_transform_with_canvas()
	var rect := Rect2(xform.origin, button.size * xform.get_scale())

	# Size the wings from the button height, keeping the image's proportions
	var height := rect.size.y * WING_SCALE
	var wing_size := Vector2(height * WING.get_width() / WING.get_height(), height)
	_left.size = wing_size
	_right.size = wing_size

	var y := rect.get_center().y - wing_size.y / 2
	_left.position = Vector2(rect.position.x - GAP - wing_size.x, y)
	_right.position = Vector2(rect.end.x + GAP, y)
