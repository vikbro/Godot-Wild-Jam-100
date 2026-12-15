extends Area2D
class_name Enemy

const ARROW_OFFSET := 5
@export var stats: EnemyStats : set = set_enemy_stat

@onready var animation_node: Node = $AnimationNode

@onready var silhoutte: Sprite2D = $Silhoutte
@onready var character_art: Sprite2D = $CharacterArt
@onready var arrow: Sprite2D = $Arrow
@onready var stats_ui: StatsUI = $StatsUI

var enemy_action_picker : EnemyActionPicker
var current_action: EnemyAction: set = set_current_action

func set_current_action(value : EnemyAction ) -> void:
	current_action = value
	pass

func EXPLODE():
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
	
	silhoutte.texture = stats.art
	arrow.position = Vector2.UP * (silhoutte.get_rect().size.y / 2 + ARROW_OFFSET)
	setup_ai()
	update_stats()

func do_turn() -> void:
	stats.block = 0
	
	if not current_action: 
		return
	
	current_action.perform_action()

func update_action() -> void:
	if not enemy_action_picker:
		return
	
	if not current_action:
		current_action = enemy_action_picker.peek_next_action()
		return
	
	var new_conditional_action := enemy_action_picker.get_first_conditional_action()
	if new_conditional_action and current_action != new_conditional_action:
		current_action = new_conditional_action

func take_damage(damage: int) -> void:
	if stats.health <= 0:
		return
	
	stats.take_damage(damage)
	
	if stats.health <=0:
		queue_free()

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


func _on_mouse_exited() -> void:
	mouseOnTop = false;
