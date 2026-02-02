extends Node

signal gameplay_starting # set up camera
signal gameplay_started # user click play button
signal scroll_limit_reached(cam_pos: Vector2) # reset ground position
signal player_dead # when player hit the obstacles
signal gameover # when player dead animation finished
signal game_restarted # when player restart the game
