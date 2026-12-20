extends EnemyAction

@export var self_damage := 5

@export var section_weight := 0.1
@export var section_color := Color(0.55, 0.2, 0.3)

var _used := false

func is_performable() -> bool:
	return not _used

func perform_action() -> void:
	_used = true
	Wheel.instance.AddNewSectionByPercentage(DamageSelf.new(), section_weight, section_color, self_damage)
	Events.player_effect_played.emit("Sued! Damage added to your wheel", display_color)
	finish(0.8)
