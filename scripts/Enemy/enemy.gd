extends Area2D
class_name Enemy

const ARROW_OFFSET := 5
@export var stats: EnemyStats : set = set_enemy_stat

@export_group("Hit Juice")
@export var flash_time := 0.18
@export var flash_color := Color(10, 10, 10, 1)
@export var hit_punch := 1.08
@export var death_time := 0.35

@export_group("Turn")
@export var announce_time := 0.8

@onready var animation_node: Node = $AnimationNode
@onready var canvas_group: CanvasGroup = %CanvasGroup
@onready var silhoutte: Sprite2D = %Silhoutte
@onready var silhoutte_outline: Sprite2D = %SilhoutteOutline
@onready var character_art: Sprite2D = %CharacterArt
@onready var name_label: Label = %NameLabel
@onready var intent_label: Label = %IntentLabel
@onready var arrow: Sprite2D = $Arrow
@onready var stats_ui: StatsUI = $StatsUI

var _flash_tween: Tween
var _punch_tween: Tween
var _dying := false

var enemy_action_picker : EnemyActionPicker
var current_action: EnemyAction: set = set_current_action

func set_current_action(value : EnemyAction ) -> void:
	current_action = value
	update_intent()


## Shows the next move above the enemy (text + colour come from the action).
func update_intent() -> void:
	if not is_node_ready():
		return
	intent_label.visible = current_action != null
	if current_action:
		intent_label.text = current_action.display_name
		intent_label.modulate = current_action.display_color
		intent_label.scale = Vector2.ONE

#const BOMB_BURST := preload("res://scene/fx/bomb_burst.tscn")
const BOMB_BURST = preload("uid://bg0bxn3y6n4qh")

func EXPLODE():
	ParticleBurst.spawn(BOMB_BURST, get_tree(), global_position)
	take_damage(10000000000000);

func set_enemy_stat(value : EnemyStats) ->void:
	stats = value.create_instance()
	
	if not stats.stats_changed.is_connected(update_stats):
		stats.stats_changed.connect(update_stats)
		stats.stats_changed.connect(update_action)
		stats.explode.connect(EXPLODE);
	update_enemy()

	pass

func setup_ai() -> void:
	if enemy_action_picker:
		enemy_action_picker.queue_free()
	
	var new_action_picker: EnemyActionPicker = stats.ai.instantiate()
	add_child(new_action_picker)
	enemy_action_picker = new_action_picker
	enemy_action_picker.enemy = self
	update_action()   # choose the first move right away

func update_stats() -> void:
	
	stats_ui.update_stats(stats)
	pass

func update_enemy() -> void:
	if not stats is Stats:
		return
	if not is_inside_tree():
		await ready
	
	var shape: Texture2D = stats.silhouette if stats.silhouette else stats.art
	silhoutte.texture = shape
	silhoutte_outline.texture = shape
	if stats.silhouette_material:
		silhoutte.material = stats.silhouette_material
	character_art.texture = stats.character_art
	name_label.text = stats.enemy_name
	arrow.position = Vector2.UP * (silhoutte.get_rect().size.y / 2 + ARROW_OFFSET)
	setup_ai()
	update_stats()

func do_turn() -> void:
	if _dying:
		# if its in the tree for its death animation skip its turn.
		Events.enemy_action_complete.emit.call_deferred(self)
		return
	stats.block = stats.hardBlock
	stats.hardBlock = 0
	
	if not current_action:
		# Nothing to do: still report back, or the handler waits forever.
		Events.enemy_action_complete.emit.call_deferred(self)
		return
	
	await announce_action()
	if _dying or not current_action:
		Events.enemy_action_complete.emit.call_deferred(self)
		return
	current_action.perform_action()


## Pops the move up above the enemy and plays a short wind-up shake, then
## waits so the player can read it before the enemy acts.
func announce_action() -> void:
	var pop := create_tween()
	intent_label.scale = Vector2.ONE * 0.6
	pop.tween_property(intent_label, "scale", Vector2.ONE * 1.5, 0.35) \
		.set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)

	var shake := create_tween()
	for offset in [-14.0, 12.0, -10.0, 8.0, -4.0, 0.0]:
		shake.tween_property(canvas_group, "position:x", offset, announce_time * 0.08)

	await get_tree().create_timer(announce_time).timeout
	create_tween().tween_property(intent_label, "scale", Vector2.ONE, 0.2)

func update_action() -> void:
	if not enemy_action_picker:
		return
	
	if not current_action:
		current_action = enemy_action_picker.peek_next_action()
		return
	
	var new_conditional_action := enemy_action_picker.get_first_conditional_action()
	if new_conditional_action and current_action != new_conditional_action:
		current_action = new_conditional_action

func Direct_damage(damage:int):
	if stats.health <= 0 or _dying:
		return
	
	stats.Direct_damage(damage)
	if damage > 0:
		flash()
	
	if stats.health <=0:
		die()

func take_damage(damage: int) -> void:
	if stats.health <= 0 or _dying:
		return
	
	stats.take_damage(damage)
	if damage > 0:
		flash()
	
	if stats.health <=0:
		die()

func flash() -> void:
	if _flash_tween:
		_flash_tween.kill()
	canvas_group.modulate = flash_color
	_flash_tween = create_tween()
	_flash_tween.tween_interval(0.05)   # hold full white for a beat
	_flash_tween.tween_property(canvas_group, "modulate", Color.WHITE, flash_time)
	if hit_punch != 1.0:
		if _punch_tween:
			_punch_tween.kill()
		canvas_group.scale = Vector2.ONE * hit_punch
		_punch_tween = create_tween()
		_punch_tween.tween_property(canvas_group, "scale", Vector2.ONE, 0.3) \
			.set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)

func die() -> void:
	if _dying:
		return
	_dying = true
	remove_from_group("enemies")
	input_pickable = false
	mouseOnTop = false
	arrow.hide()
	stats_ui.hide()
	if _punch_tween:
		_punch_tween.kill()
	var tween := create_tween().set_parallel()
	tween.tween_property(canvas_group, "scale", Vector2.ZERO, death_time) \
		.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_IN)
	tween.tween_property(self, "modulate:a", 0.0, death_time)
	tween.chain().tween_callback(queue_free)

func _on_area_entered(_area: Area2D) -> void:
	arrow.show()
	pass # Replace with function body.

func _on_area_exited(_area: Area2D) -> void:
	arrow.hide()
	
	pass # Replace with function body.

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton \
			and event.button_index == MOUSE_BUTTON_LEFT \
			and event.pressed:
		Events.target_aim_ended.emit(self)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("mouse_click") and mouseOnTop:
		Events.enemy_clicked.emit(self)

var mouseOnTop:bool = false;

func _on_mouse_entered() -> void:
	mouseOnTop = true;
	animation_node.clockwise = false

func _on_mouse_exited() -> void:
	mouseOnTop = false;
	animation_node.clockwise = true
