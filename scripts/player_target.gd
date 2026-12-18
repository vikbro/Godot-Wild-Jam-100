extends Area2D
class_name PlayerTarget
## The player's spot in a battle scene, like the player Area2D in battle.tscn.
## Enemy AI finds it through the "player" group (EnemyActionPicker) and attacks
## its position. The damage is passed on to the Player autoload, which owns the
## player's stats and updates the health bar.
## Move the node in the editor to change where enemies attack.


func take_damage(damage: int) -> void:
	Player.instance.take_damage(damage)
