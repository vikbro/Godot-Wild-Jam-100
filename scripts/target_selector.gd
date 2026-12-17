extends Node2D

const ARC_POINTS := 8

@onready var area_2d: Area2D = $Area2D
@onready var target_selector_arc: Line2D = $CanvasLayer/TargetSelectorArc

#Maybe add the Effect (Section here)?
var end_target: CanvasItem
var targeting := false

func _ready() -> void:
	Events.target_aim_started.connect(_on_aim_started)
	Events.target_aim_ended.connect(_on_aim_ended)

func _process(delta: float) -> void:
	if not targeting or not end_target:
		return
	
	area_2d.position = get_local_mouse_position()
	target_selector_arc.points = _get_points()


func _get_points() -> Array:
	var points := []
	var start := end_target.get_global_transform_with_canvas().origin
	# Start from the right edge of a Sprite2D target (the player); targets
	# without one (e.g. the wheel's centre) start from their own position.
	var sprite := end_target.get_node_or_null("Sprite2D") as Sprite2D
	if sprite:
		start.x += sprite.get_rect().size.x / 2
	var target := get_viewport().get_mouse_position()
	var distance := (target - start)
	
	for i in range(ARC_POINTS):
		var t := (1.0 / ARC_POINTS) * i
		var x := start.x + (distance.x / ARC_POINTS) * i
		var y := start.y + ease_out_cubic(t) * distance.y
		points.append(Vector2(x,y))
	
	points.append(target)
	
	return points
	pass

# We could have a different looking function depending on the effect?
func ease_out_cubic(number: float) -> float: 
	return 1.0 - pow(1.0 - number, 3.0)


func _on_aim_started(target_from: CanvasItem) -> void:
#	Check if its player

	targeting = true
	area_2d.monitoring = true
	area_2d.monitorable = true
	end_target = target_from
	
	pass

func _on_aim_ended(_target_from: CanvasItem) -> void:
	
	targeting = false
	target_selector_arc.clear_points()
	area_2d.position = Vector2.ZERO
	area_2d.monitoring = false
	area_2d.monitorable = false
	end_target = null
	
	
	
	pass
