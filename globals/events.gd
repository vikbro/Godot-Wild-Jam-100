extends Node


signal target_aim_started(target_from: Area2D)
signal target_aim_ended(target_to:Area2D)

#Player related events
signal player_turn_ended

#Enemy related events
signal enemy_action_complete(enemy:Enemy)
signal enemy_turn_ended
signal enemy_clicked(enemy:Enemy)

#fuck :>
signal enemySpawned(enemy:Enemy)
