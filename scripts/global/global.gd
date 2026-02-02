# Containing variables related to global game information
extends Node

# ======== GAME STATE INFORMATION ======== 
# true: still playing into (user can't click anything) 
# false: gameplay started (all of the game functions were activated)
var is_gameplay_started: bool = false
# used in update score condition
var is_game_over: bool = false

# ======== PLAYER INFORMATION ========
var newest_score: float = 0
var highscore: float = 0
