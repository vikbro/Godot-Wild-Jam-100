class_name Player

extends Node2D

@export var stats: PlayerStats : set = set_player_stats
var allSections:Array[Wheel.SectionToWeight]

static var instance:Player

func set_player_stats(value : PlayerStats) ->void:
	stats = value.create_instance()
	
	if not stats.stats_changed.is_connected(updateVisuals):
		stats.stats_changed.connect(updateVisuals)

func updateVisuals():
	if stats.health <= 0:
		%WinScreen.startMenu(false)
		pass
	
	Healthbar.SetValue(stats.health)
	pass

func _ready() -> void:
	instance = self


func take_damage(damage: int) -> void:
	stats.take_damage(damage)
