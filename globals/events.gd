extends Node

#Player related events
signal player_turn_ended

#Enemy related events
signal enemy_action_complete(enemy:Enemy)
signal enemy_turn_ended
