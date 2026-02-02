extends Node2D

@onready var _camera = $Camera
@onready var _ground = $Ground
@onready var _background = $Background
@onready var _player = $Player
@onready var _ground_obstacle_spawn_pos = $GroundObstacleSpawn
@onready var _ground_obstacle_despawn_pos = $GroundObstacleDespawn
@onready var _score_ui = $ScoreUI

const _OBS_BARREL = preload(Constants.SCENE_PATHS.obs_barrel)

func _ready() -> void:
	_player.set_speed(Constants.INITIAL_PLAYER_SPEED)
	_ground_obstacle_despawn_pos.position.x = Constants.GAMEPLAY_CAMERA_POS - 150.0
	
	SignalManager.player_dead.connect(_on_player_dead)
	SignalManager.game_restarted.connect(_on_game_restarted)
	SignalManager.gameplay_started.connect(_on_game_started)
	SignalManager.gameover.connect(_on_gameover)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not Global.is_gameplay_started:
		_start_intro(delta)
	
	# set ground position back, when reached left side camera position
	_reset_ground_position()
	
	# spawn & despwan
	var ground_obstacles: Array[Node] = get_tree().get_nodes_in_group("ground_obstacle")
	if ground_obstacles.is_empty():
		if Global.is_gameplay_started:
			_spawn_ground_obstacle()
	else:
		_despawn_ground_obstacle(ground_obstacles[0])
		
	# update score
	_update_score(delta)

# intro: character running to the center
func _start_intro(delta: float) -> void:
	var target_x = HelperFunction.get_center_abscissa() / 2
	_player.start_moving()
	
	if _player.position.x >= target_x:
		set_process(false)
		# stop the movement
		_player.stop_moving()
		$FakeGround.queue_free()
		# show main menu
		await get_tree().create_timer(0.5).timeout
		$MainMenu.show()
	
func _on_game_started() -> void:
	# move the camera position
	SignalManager.gameplay_starting.emit()
	await get_tree().create_timer(3).timeout
	set_process(true)
		
	# start to scroll the ground & move the parallax
	_ground.start_scrolling = true
	_background.set_scrolling(true)
	$PauseUI.show_pause_button()
	
	# trigger player to change to running animation
	Global.is_gameplay_started = true
	
func _reset_ground_position():
	if _ground.position.x <= _camera.position.x:
		SignalManager.scroll_limit_reached.emit(_camera.position)

# spawning obstacle
func _spawn_ground_obstacle() -> void:
	var barrel = _OBS_BARREL.instantiate()
	barrel.position = _ground_obstacle_spawn_pos.position
	add_child(barrel)
	
# despawning obstacle
func _despawn_ground_obstacle(node: Node) -> void:
	if node.position.x <= _ground_obstacle_despawn_pos.position.x:
		node.queue_free()

# handle player dead. This function didn't handle game over UI
func _on_player_dead() -> void:
	Global.is_game_over = true
	_score_ui.update_score_global()
	
	# stop player animation, scrolling ground background, and obstacle
	get_tree().set_group("obstacle", "is_moving", false)
	_player.is_dead = true
	_ground.start_scrolling = false
	_background.set_scrolling(false)
	
func _update_score(delta: float) -> void:
	if not Global.is_game_over && Global.is_gameplay_started:
		# update score
		_score_ui.increment_score(Constants.SCORE_PER_SECOND * delta)
		# update highscore
		if _score_ui.get_score() > _score_ui.get_highscore():
			_score_ui.set_highscore(_score_ui.get_score())
	
func _on_game_restarted() -> void:
	Global.is_gameplay_started = false
	Global.is_game_over = false
	get_tree().reload_current_scene()

func _on_gameover() -> void:
	await get_tree().create_timer(0.4).timeout
	_score_ui.hide()
	$PauseUI.show_pause_button(false)
	$GameoverUI.show_gameover()
	
	
