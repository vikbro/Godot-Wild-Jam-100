extends Node


signal target_aim_started(target_from: Area2D)
signal target_aim_ended(target_to:Area2D)

#Player related events
signal player_turn_ended
## Something happened for the player (a wheel section, a to-do option...).
## EffectPopup (scene/UI/effect_popup.tscn) shows `text` in `color`.
signal player_effect_played(text: String, color: Color)

#Enemy related events
signal enemy_action_complete(enemy:Enemy)
signal enemy_turn_ended
signal enemy_clicked(enemy:Enemy)

#fuck :>
signal enemySpawned(enemy:Enemy)
