extends CanvasLayer
## Debug overlay. A CanvasLayer draws in screen pixels from the top-left corner
## (the camera doesn't move it), so the Button is anchored to the top-right
## corner of the screen to stay visible at any window size.
## Press it to open / close the to-do list.

## The TodoList node to open and close (set in Game.tscn).
@export var todo_list: Node

@onready var _button: Button = $Button


func _ready() -> void:
	_update_text()


func _on_button_pressed() -> void:
	if todo_list == null:
		push_warning("DEBUG TOOL: set 'Todo List' in the Inspector.")
		return
	if todo_list.is_open:
		todo_list.close()
	else:
		todo_list.open()
	_update_text()


func _update_text() -> void:
	var open: bool = todo_list != null and todo_list.is_open
	_button.text = "EXIT TODO" if open else "ENTER TODO"
