extends EnemyAction

@export var block := 6

func perform_action() -> void:
	if enemy:
		var effect := BlockEffect.new()
		effect.amount = block
		effect.execute([enemy])
	
	finish(0.6)   # short pause so the player can see it
