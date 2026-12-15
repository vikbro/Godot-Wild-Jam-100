extends Stats
class_name EnemyStats
## Everything that makes one enemy type different. Make a new enemy by creating
## a new EnemyStats resource (right-click a folder > Create New > Resource >
## EnemyStats) and filling these in. The Enemy scene reads them at runtime.

## Shown above the enemy.
@export var enemy_name := "Enemy"
## The shape behind the character. It spins, and the pattern material is
## drawn inside it.
@export var silhouette: Texture2D
## Optional pattern for the silhouette (e.g. res://custom_resources/pattern_wine.tres).
## Leave empty to keep the one set in enemy.tscn.
@export var silhouette_material: Material
## The character drawn on top of the silhouette. It does not spin.
@export var character_art: Texture2D
## The enemy's moves: a scene with an EnemyActionPicker root and EnemyAction children.
@export var ai: PackedScene
