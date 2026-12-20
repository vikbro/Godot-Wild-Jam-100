extends EnemyAction

@export var block := 6
## Optional burst played on the enemy when it blocks (e.g. money for the CEO).
@export var particles: PackedScene

func perform_action() -> void:
	if enemy:
		var effect := BlockEffect.new()
		effect.amount = block
		effect.execute([enemy])
		ParticleBurst.spawn(particles, get_tree(), enemy.global_position)
	
	finish(0.6)   # short pause so the player can see it
