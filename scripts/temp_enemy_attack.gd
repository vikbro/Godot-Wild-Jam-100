extends Button

@onready var enemy_handler: EnemyHandler = $"../EnemyHandler"

func _ready() -> void:
	Events.player_turn_ended.connect(enemy_handler.start_turn)

func _on_pressed() -> void:
	Events.player_turn_ended.emit()
	enemy_handler.reset_enemy_actions()
	
	pass # Replace with function body.
