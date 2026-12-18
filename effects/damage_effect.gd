extends Effect
class_name DamageEffect

var amount := 0

func execute(targets: Array[Node]) -> void:
	for target in targets:
		if not target:
			continue
		# Enemies, the Player, the PlayerTarget in Game.tscn and the test
		# player in battle.tscn all have take_damage().
		if target.has_method("take_damage"):
			target.take_damage(amount)
