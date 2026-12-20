extends HBoxContainer
class_name StatsUI

@export var tween_time := 0.3

@onready var block: TextureProgressBar = $Block
@onready var block_label: Label = %BlockLabel

@onready var health: TextureProgressBar = $Health
@onready var health_label: Label = %HealthLabel

@onready var bomb: TextureProgressBar = $Bomb
@onready var bomb_label: Label = %BombLabel

## The bomb number turns this colour when one more stack would explode.
@export var bomb_danger_color := Color(1, 0.4, 0.3)

var _health_tween: Tween
var _block_tween: Tween
var _bomb_tween: Tween
var _block_max := 0
var _last_block := 0

func update_stats(stats: Stats) -> void:
	block_label.text = str(stats.block + stats.hardBlock)
	health_label.text = str(stats.health)

	health.max_value = stats.max_health
	_health_tween = _tween_value(health, stats.health, _health_tween)

	if stats.block > _last_block:
		_block_max = stats.block      # gained block - new full ring
	elif stats.block == 0:
		_block_max = 0                # block is gone - reset for the next one
	_last_block = stats.block
	block.max_value = maxi(_block_max, 1)
	_block_tween = _tween_value(block, stats.block, _block_tween)

	# Bomb ring: stacks out of Stats.MAX_BOMBS. Full ring = the next bomb explodes.
	bomb_label.text = str(stats.bombStacks)
	bomb.max_value = Stats.MAX_BOMBS
	_bomb_tween = _tween_value(bomb, stats.bombStacks, _bomb_tween)
	var danger := stats.bombStacks >= Stats.MAX_BOMBS
	bomb_label.add_theme_color_override("font_color", bomb_danger_color if danger else Color(1, 0.95, 0.85))

	block.visible = stats.block > 0
	health.visible = stats.health > 0
	bomb.visible = stats.bombStacks > 0

func _tween_value(bar: TextureProgressBar, to: float, tween: Tween) -> Tween:
	if tween:
		tween.kill()
	tween = create_tween()
	tween.tween_property(bar, "value", to, tween_time) \
		.set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	return tween
