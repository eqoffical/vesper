extends Node
# Sprite buttons: gray by default, color on hover/focus, darker color on press.

const SHADER_CODE := """
shader_type canvas_item;
uniform float gray = 1.0;
uniform float brightness = 1.0;

void fragment() {
	float lum = dot(COLOR.rgb, vec3(0.299, 0.587, 0.114));
	COLOR.rgb = mix(COLOR.rgb, vec3(lum), gray) * brightness;
}
"""

var _shader := Shader.new()

func _enter_tree() -> void:
	_shader.code = SHADER_CODE
	get_tree().node_added.connect(_on_node_added)

func _on_node_added(node: Node) -> void:
	if node is BaseButton and node.theme_type_variation == &"":
		_setup.call_deferred(node)  # wait until its children exist

func _setup(button: BaseButton) -> void:
	# Only sprite buttons: TextureButtons, or any button with a TextureRect child
	if not button is TextureButton and button.find_children("*", "TextureRect", true, false).is_empty():
		return
	print("ButtonColors: ", button.name, " (", button.get_class(), ")")

	var mat := ShaderMaterial.new()  # one per button, so they change separately
	mat.shader = _shader
	button.material = mat
	_share_material(button)

	var update := _update.bind(button)
	button.draw.connect(update)
	button.focus_entered.connect(update)
	button.focus_exited.connect(update)
	_update(button)

func _share_material(node: Node) -> void:
	for child in node.get_children():
		if child is CanvasItem:
			child.use_parent_material = true  # child sprites get the effect too
		_share_material(child)

func _update(button: BaseButton) -> void:
	var gray := 1.0
	var brightness := 0.8  # default: gray

	if not button.disabled:
		var mode := button.get_draw_mode()
		if mode == BaseButton.DRAW_PRESSED or mode == BaseButton.DRAW_HOVER_PRESSED:
			gray = 0.0
			brightness = 0.65  # pressed: darker color
		elif button.has_focus() or button.is_hovered():
			gray = 0.0
			brightness = 1.0  # hovered: full color

	button.material.set_shader_parameter("gray", gray)
	button.material.set_shader_parameter("brightness", brightness)
