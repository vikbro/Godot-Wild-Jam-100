class_name Player

extends Node2D

@export var stats: PlayerStats : set = set_player_stats
var allSections:Array[Wheel.SectionToWeight]

static var instance:Player

#const HEART_BURST := preload("res://scene/fx/heart_burst.tscn")
#const HEART_BURST = preload("res://scene/Particle/heart_burst.tscn")
const HEART_BURST = preload("res://scene/Particle/heart_burst.tscn")


var _last_health := -1

func set_player_stats(value : PlayerStats) ->void:
	stats = value.create_instance()
	_last_health = stats.health
	
	if not stats.stats_changed.is_connected(updateVisuals):
		stats.stats_changed.connect(updateVisuals)

func updateVisuals():
	if stats.health <= 0:
		Wheel.instance.Lose()
		pass
	
	Healthbar.SetValue(stats.health)
	
	# Any heal (wheel Heal section, to-do Heal option...): hearts on the player.
	if _last_health >= 0 and stats.health > _last_health:
		var spot := get_tree().get_first_node_in_group("player") as Node2D
		if spot:
			ParticleBurst.spawn(HEART_BURST, get_tree(), spot.global_position)
	_last_health = stats.health
	pass

func _ready() -> void:
	instance = self


func take_damage(damage: int) -> void:
	stats.take_damage(damage)
