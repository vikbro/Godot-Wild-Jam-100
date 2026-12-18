extends Area2D
#class_name Player

const ARROW_OFFSET := 5
@export var stats: Stats : set = set_stat

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var stats_ui: StatsUI = $StatsUI

var enemy_action_picker : EnemyActionPicker
var current_action: EnemyAction: set = set_current_action

func set_current_action(value : EnemyAction ) -> void:
	current_action = value
	pass

func set_stat(value : Stats) ->void:
	stats = value.create_instance()
	
	if not stats.stats_changed.is_connected(update_stats):
		stats.stats_changed.connect(update_stats)
	
	update_enemy()

	pass

func setup_ai() -> void:
	if enemy_action_picker:
		enemy_action_picker.queue_free()
	
	var new_action_picker: EnemyActionPicker = stats.ai.instantiate()
	add_child(new_action_picker)
	enemy_action_picker = new_action_picker

func _ready() -> void:
	await get_tree().create_timer(2).timeout
	take_damage(6)
	stats.block += 4

func update_stats() -> void:
	stats_ui.update_stats(stats)
	pass

func update_enemy() -> void:
	if not stats is Stats:
		return
	if not is_inside_tree():
		await ready
	
	sprite_2d.texture = stats.art
	#arrow.position = Vector2.UP * (sprite_2d.get_rect().size.y / 2 + ARROW_OFFSET)
	#setup_ai()
	update_stats()

func take_damage(damage: int) -> void:
	if stats.health <= 0:
		return
	
	stats.take_damage(damage)
	
	if stats.health <=0:
		queue_free()


func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton \
			and event.button_index == MOUSE_BUTTON_LEFT \
			and event.pressed:
		Events.target_aim_started.emit(self)
