extends CanvasLayer

@onready var pause_menu = $PauseMenu
@onready var pause_button = $ButtonContainer/MarginContainer/PauseButton

var _is_paused: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.show()
	pause_button.hide()	
	pause_menu.hide()
	
func _unhandled_input(event: InputEvent) -> void:
	if Global.is_gameplay_started:
		if event.is_action_pressed("pause"):
			_on_toggle_pause()

func _on_toggle_pause() -> void:
	_is_paused = !_is_paused
	get_tree().paused = _is_paused
	
	if _is_paused:
		pause_menu.show()
		pause_button.hide()
	else:
		pause_menu.hide()
		pause_button.show()

func _on_exit_button_pressed() -> void:
	get_tree().quit()
	
func show_pause_button(value: bool = true) -> void:
	if value:
		pause_button.show()
	else:
		pause_button.hide()
