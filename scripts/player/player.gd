extends CharacterBody2D

@export var speed: float
@export var jump: float
@export var is_dead: bool = false

@onready var _sprite = $AnimatedSprite2D

var _is_ducking: bool = false
var _start_moving: bool = false

func _unhandled_input(event: InputEvent) -> void:
	if Global.is_gameplay_started:
		# handle jump
		if event.is_action_pressed("jump") and is_on_floor():
			velocity.y = jump
		# handle duck
		if event.is_action_pressed("duck") and is_on_floor():
			_is_ducking = true
		elif event.is_action_released("duck"):
			_is_ducking = false

func _physics_process(delta: float) -> void:
	if _start_moving:
		velocity.x = 1.0 * speed
	else:
		velocity.x = 0.0
		
	if is_dead:
		_sprite.play("die")
		#_sprite.animation_finished.emit()
		return
	
	# handle gravity
	if not is_on_floor():
		velocity += get_gravity() * delta
		_sprite.play("jump")
	else:
		if _is_ducking:
			_sprite.play("duck")
		else:
			if velocity.x > 0.0 || Global.is_gameplay_started:
				_sprite.play("run")
			elif velocity.x == 0.0:
				_sprite.play("idle")
			
	# handle collision
	if _is_ducking:
		$NormalCollision.hide()
		$DuckingCollision.show()
	else:
		$NormalCollision.show()
		$DuckingCollision.hide()
		
	move_and_slide()

func start_moving() -> void:
	_start_moving = true
	
func stop_moving() -> void:
	_start_moving = false	

func set_speed(value: float, increasing: bool = false) -> void:
	if not increasing:
		speed = value
	else:
		speed += value
		
func _on_animated_sprite_2d_animation_finished() -> void:
	if _sprite.animation == "die":
		SignalManager.gameover.emit()
		self.queue_free()
