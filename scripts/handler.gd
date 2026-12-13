extends Node

var games = ["TWJ", "MWA", "SD", "HCM"]

func _ready() -> void:
	if MainGame.lives < 1:
		Music.stop()
		get_tree().change_scene_to_file("res://scenes/Result.tscn")
	else:
		if MainGame.Passed & 2 != 0 and MainGame.Passed % 4 == 0:
			print("shuffle time!")
			games.shuffle()
			MainGame.ID = 0
			await get_tree().create_timer(3.0).timeout
			play_game(MainGame.ID)
		else:
			await get_tree().create_timer(3.0).timeout
			play_game(MainGame.ID)

	
func play_game(GamesID):
	if games[GamesID] == "TWJ":
		get_tree().change_scene_to_file("res://scenes/Typing.tscn")
	elif games[GamesID] == "MWA":
		get_tree().change_scene_to_file("res://scenes/Math.tscn")
	elif games[GamesID] == "SD":
		get_tree().change_scene_to_file("res://scenes/Sorting.tscn")
	elif games[GamesID] == "HCM":
		get_tree().change_scene_to_file("res://scenes/Memory.tscn")
