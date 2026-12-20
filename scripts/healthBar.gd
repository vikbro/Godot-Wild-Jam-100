class_name Healthbar

extends TextureProgressBar

static var instance:Healthbar

static func SetValue(value_:float):
	if not instance == null:
		instance.value = value_

func _ready() -> void:
	instance = self
