class_name section_display

extends Control

signal sectionChosen
var section:Section
var hovering:bool

func SetSection(section_:Section):
	$Label.text = section_.GetName();
	section = section_
	print( section.GetTooltipText())
	self.tooltip_text = section.GetTooltipText()

func SetTexture(texture_:Texture2D):
	$TextureRect.material.set_shader_parameter("centerTexture", texture_);
	pass

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("mouse_click") && hovering:
		sectionChosen.emit(section)

func _on_area_2d_mouse_entered() -> void:
	hovering = true;


func _on_area_2d_mouse_exited() -> void:
	hovering = false;
