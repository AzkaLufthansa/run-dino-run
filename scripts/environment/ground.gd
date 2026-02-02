extends StaticBody2D

@export var start_scrolling: bool = false

var _ground_start_pos: Vector2

func _ready() -> void:
	_ground_start_pos = self.position
	SignalManager.scroll_limit_reached.connect(_on_scroll_limit_reached)

func _physics_process(delta: float) -> void:
	if start_scrolling == true:
		position.x -= Constants.INITIAL_GROUND_SPEED * delta
	
func _on_scroll_limit_reached(cam_pos) -> void:
	self.position.x = _ground_start_pos.x + cam_pos.x
