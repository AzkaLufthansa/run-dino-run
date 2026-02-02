extends Area2D

@export var is_moving: bool = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if is_moving:
		position.x -= Constants.INITIAL_GROUND_SPEED * delta

func _on_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	if body.is_in_group("player"):
		SignalManager.player_dead.emit()
