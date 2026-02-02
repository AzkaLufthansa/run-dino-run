extends ParallaxBackground

@export var is_start_scrolling: bool = false

@onready var _tree1 = $Tree1
@onready var _tree2 = $Tree2
@onready var _tree3 = $Tree3
@onready var _tree4 = $Tree4

func _ready() -> void:
	set_scrolling(is_start_scrolling)

func set_scrolling(value: bool) -> void:
	if value:
		_tree1.autoscroll.x = -10.0
		_tree2.autoscroll.x = -20.0
		_tree3.autoscroll.x = -30.0
		_tree4.autoscroll.x = -40.0
	else:
		_tree1.autoscroll.x = 0.0
		_tree2.autoscroll.x = 0.0
		_tree3.autoscroll.x = 0.0
		_tree4.autoscroll.x = 0.0
