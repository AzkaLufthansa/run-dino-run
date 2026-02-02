extends CanvasLayer

var _score: float = 0.0
var _highscore: float = 10

@onready var score_text = %ScoreValue
@onready var highscore_text = %HighscoreValue

func _ready() -> void: 
	self.show()
	_highscore = Global.highscore
	highscore_text.text = str(int(_highscore))

func increment_score(value: float) -> void:
	_score += value
	_update_score_text(false)
	
func set_highscore(value: float) -> void:
	_highscore = value
	_update_score_text(true)
	
func get_score() -> float:
	return _score
	
func get_highscore() -> float:
	return _highscore

func _update_score_text(is_highscore: bool = false) -> void:
	if is_highscore:
		highscore_text.text = str(int(_highscore))
	else:
		score_text.text = str(int(_score))

func update_score_global() -> void:
	Global.newest_score = _score
	if Global.highscore < _highscore:
		print("Highscore updated!")
		Global.highscore = _highscore
