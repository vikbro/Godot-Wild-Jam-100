class_name Healthbar

extends TextureProgressBar

static var instance:Healthbar

static func SetValue(value_:float):
	instance.value = value_

func _ready() -> void:
	instance = self
