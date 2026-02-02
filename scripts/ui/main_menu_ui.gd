extends CanvasLayer

func _ready() -> void:
	self.hide()

func _on_play_button_pressed() -> void:
	self.hide()
	SignalManager.gameplay_started.emit()
