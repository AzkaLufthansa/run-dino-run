extends CanvasLayer

@onready var _score_text = %ScoreText
@onready var _highscore_text = %HighscoreText

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.hide()

# called when player die animation finished
func show_gameover() -> void:
	self.show()
	get_tree().paused = true
	
	_score_text.text = str(int(Global.newest_score))
	_highscore_text.text = str(int(Global.highscore))
	
func _on_restart_button_pressed() -> void:
	get_tree().paused = false
	SignalManager.game_restarted.emit()

func _on_exit_button_pressed() -> void:
	get_tree().quit()
