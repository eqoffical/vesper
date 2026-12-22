extends CanvasLayer
# Shows "> " and " <" beside the text of whichever menu button has focus.
# Hovering a button gives it focus (see ui_sounds.gd), so this covers mouse,
# keyboard and gamepad alike, in every scene.
#
# Buttons with a theme type variation (e.g. the SaveSlot tiles) are skipped:
# they have their own highlight.
#
# Later: replace the Labels with TextureRects to use drawn wings.

const GAP := 6.0  # space between the button text and each wing

var _left := Label.new()
var _right := Label.new()
var _styled_for: Button  # the button the wings were last styled to match

func _ready() -> void:
	layer = 10  # draw above normal scene UI
	_left.text = ">"
	_right.text = "<"
	for wing: Label in [_left, _right]:
		wing.mouse_filter = Control.MOUSE_FILTER_IGNORE  # never block clicks
		wing.visible = false
		add_child(wing)

func _process(_delta: float) -> void:
	var button := get_viewport().gui_get_focus_owner() as Button
	var show := button != null \
		and button.is_visible_in_tree() \
		and button.text != "" \
		and button.theme_type_variation == &""
	_left.visible = show
	_right.visible = show
	if show:
		_place(button)

func _place(button: Button) -> void:
	var font := button.get_theme_font("font")
	var font_size := button.get_theme_font_size("font_size")

	# Match the button's font, size and highlight color (only when focus moves
	# to a different button, not every frame)
	if button != _styled_for:
		_styled_for = button
		var color := button.get_theme_color("font_focus_color")
		for wing: Label in [_left, _right]:
			wing.add_theme_font_override("font", font)
			wing.add_theme_font_size_override("font_size", font_size)
			wing.add_theme_color_override("font_color", color)
			wing.size = wing.get_minimum_size()

	var text_width := font.get_string_size(button.text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x

	# Button rectangle in screen space
	var xform := button.get_global_transform_with_canvas()
	var rect := Rect2(xform.origin, button.size * xform.get_scale())

	# Horizontal center of the text, depending on the button's alignment
	var style := button.get_theme_stylebox("normal")
	var text_center: float
	match button.alignment:
		HORIZONTAL_ALIGNMENT_LEFT:
			text_center = rect.position.x + style.get_margin(SIDE_LEFT) + text_width / 2
		HORIZONTAL_ALIGNMENT_RIGHT:
			text_center = rect.end.x - style.get_margin(SIDE_RIGHT) - text_width / 2
		_:
			text_center = rect.get_center().x

	var y := rect.get_center().y - _left.size.y / 2
	_left.position = Vector2(text_center - text_width / 2 - GAP - _left.size.x, y)
	_right.position = Vector2(text_center + text_width / 2 + GAP, y)
