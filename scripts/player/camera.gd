extends Camera2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalManager.gameplay_starting.connect(on_gameplay_starting)

func on_gameplay_starting() -> void:
	#await get_tree().create_timer(0.3).timeout
	
	var tween = create_tween()
	tween.tween_property(self, "position", Vector2(Constants.GAMEPLAY_CAMERA_POS, 0), 2.0)
