extends CPUParticles2D
class_name ParticleBurst

static func spawn(scene: PackedScene, tree: SceneTree, where: Vector2) -> void:
	if scene == null or tree == null or tree.current_scene == null:
		return
	var burst := scene.instantiate() as Node2D
	tree.current_scene.add_child(burst)
	burst.global_position = where

func _ready() -> void:
	one_shot = true
	emitting = true
	# Free after the last particle is gone (lifetime, plus a little margin).
	get_tree().create_timer(lifetime * 1.5, false).timeout.connect(queue_free)
