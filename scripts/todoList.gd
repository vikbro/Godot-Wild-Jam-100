extends Node2D

@export var sectionsStartingPosition:Node2D

@export var open_on_start := false
@export var open_time := 0.6
@export var close_time := 0.4
@export var swoop_in_time := 0.45
@export var swoop_out_time := 0.18
@export var debug_toggle_key: Key = KEY_T

@export var option_hints := {
	"Boost section size": "Click a section on the wheel to make it bigger",
	"Heal": "Healed!",
}

var is_open := false

var _current_option: Node
var _ui_rest_y := 0.0
var _wheel_home_position := Vector2.ZERO
var _wheel_home_scale := Vector2.ONE
var _ui_tween: Tween
var _wheel_tween: Tween
var _swoop: Tween

@onready var _ui: Control = $UI
@onready var _wheel_slot: Control = %WheelSlot
@onready var _area: Control = %ModificationArea
@onready var _slot: Control = %Slot
@onready var _placeholder: Label = %Placeholder
@onready var _basic_section = %BasicSection
@onready var _add_section: Node2D = %AddSectionScene

func _ready() -> void:
	_ui_rest_y = _ui.position.y
	for option in _basic_section.allOptions:
		option.optionChosen.connect(_on_option_chosen)
		_add_juice(option.checkBox)
	_ui.hide()
	if open_on_start:
		open()

func _unhandled_input(event: InputEvent) -> void:
	var key := event as InputEventKey
	if key and key.pressed and not key.echo and debug_toggle_key != KEY_NONE \
			and key.keycode == debug_toggle_key:
		if is_open:
			close()
		else:
			open()

func open() -> void:
	if is_open:
		return
	
	%BasicSection.start()
	$UI/Panels/LeftPanel/Content/Tasks/BattleSection.start()
	%AddSectionScene.start()
	%AddSectionScene.global_position = sectionsStartingPosition.global_position
	
	Wheel.Unlock()
	
	is_open = true
	show()  
	_ui.show()
	_ui.modulate.a = 0.0
	await get_tree().process_frame

	_kill(_ui_tween)
	_ui_tween = create_tween().set_parallel()
	_ui_tween.tween_property(_ui, "modulate:a", 1.0, open_time * 0.5)
	_ui_tween.tween_property(_ui, "position:y", _ui_rest_y, open_time).from(_ui_rest_y + 80.0) \
		.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)

	var wheel := Wheel.instance
	if wheel:
		wheel.ResetRotation();
		_wheel_home_position = wheel.position
		_wheel_home_scale = wheel.scale
		_move_wheel(_wheel_target_position(wheel), _wheel_target_scale(wheel), open_time)

func close() -> void:
	if not is_open:
		return
	is_open = false
	Wheel.Unlock()
	_kill(_ui_tween)
	_ui_tween = create_tween().set_parallel()
	_ui_tween.tween_property(_ui, "modulate:a", 0.0, close_time)
	_ui_tween.tween_property(_ui, "position:y", _ui_rest_y + 80.0, close_time) \
		.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_IN)
	_ui_tween.chain().tween_callback(hide)
	_ui_tween.tween_property(_ui, "position:y", _ui_rest_y, 0.0)

	if Wheel.instance:
		_move_wheel(_wheel_home_position, _wheel_home_scale, close_time)

func _move_wheel(to_position: Vector2, to_scale: Vector2, time: float) -> void:
	var wheel := Wheel.instance
	_kill(_wheel_tween)
	_wheel_tween = create_tween().set_parallel()
	_wheel_tween.tween_property(wheel, "position", to_position, time) \
		.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	_wheel_tween.tween_property(wheel, "scale", to_scale, time) \
		.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)

func _wheel_target_position(wheel: Wheel) -> Vector2:
	var slot_center: Vector2 = _wheel_slot.get_global_transform() * (_wheel_slot.size * 0.5)
	var parent_xform := (wheel.get_parent() as CanvasItem).get_global_transform()
	return parent_xform.affine_inverse() * slot_center - wheel.pivot_offset

func _wheel_target_scale(wheel: Wheel) -> Vector2:
	var slot_width := _wheel_slot.size.x * _wheel_slot.get_global_transform().get_scale().x
	var parent_scale := (wheel.get_parent() as CanvasItem).get_global_transform().get_scale().x
	var wheel_width: float = (wheel.get_node("TextureRect") as Control).size.x
	return Vector2.ONE * (slot_width / parent_scale / wheel_width)

func _on_option_chosen(option: Node) -> void:
	if option == _current_option:
		return
	_current_option = option
	_kill(_swoop)
	var width := _area.size.x
	_swoop = create_tween()
	_swoop.tween_property(_slot, "position:x", -width, swoop_out_time) \
		.set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	_swoop.tween_callback(_show_option.bind(option))
	_swoop.tween_property(_slot, "position:x", 0.0, swoop_in_time).from(width) \
		.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)

func _show_option(option: Node) -> void:
	if option is ChooseNewSection:
		_placeholder.hide()
		var center: Vector2 = _area.get_global_transform() * (_area.size * 0.5)
		var tween := create_tween()
		tween.tween_property(_add_section, "global_position", center, swoop_in_time) \
			.from(center + Vector2(900, 0)).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
		return
	_placeholder.text = option_hints.get(option.checkBox.text, option.checkBox.text)
	_placeholder.show()

func _add_juice(box: CheckBox) -> void:
	box.resized.connect(_on_box_resized.bind(box))
	box.mouse_entered.connect(_on_box_hover.bind(box, true))
	box.mouse_exited.connect(_on_box_hover.bind(box, false))
	box.toggled.connect(_on_box_toggled.bind(box))

func _on_box_resized(box: CheckBox) -> void:
	# Grow from the checkbox side so the text doesn't slide sideways.
	box.pivot_offset = Vector2(0.0, box.size.y * 0.5)

func _on_box_hover(box: CheckBox, hovered: bool) -> void:
	_bounce(box, 1.05 if hovered and not box.disabled else 1.0, 0.25)

func _on_box_toggled(on: bool, box: CheckBox) -> void:
	if on:
		box.scale = Vector2.ONE * 1.12
		_bounce(box, 1.0, 0.4)

func _bounce(node: Control, target: float, time: float) -> void:
	node.create_tween().tween_property(node, "scale", Vector2.ONE * target, time) \
		.set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)

func _kill(tween: Tween) -> void:
	if tween:
		tween.kill()
