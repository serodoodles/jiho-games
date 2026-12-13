extends Node

var pick = ""
var words = ["JIHO", "JIWOO", "HAEUN", "LINA", "AYUN", "FUN", "SERO"]
@onready var timer: Timer = $"../Timer"
@onready var player = $"../answer"
@onready var Jiho = $"../Jiho"
@onready var JihoGFReal = $"../Jiwoo"
@onready var word = $"../Word"
@onready var error = $"../Error"

func _ready() -> void:
	pick = words[int(randf_range(0, 6))]
	word.text = "Type: " + pick
	timer.wait_time = MainGame.TWJ_time
	timer.start()
	Jiho.play("idle")
	JihoGFReal.play("idle")
	print("start!")


func _on_timer_timeout() -> void:
	print("time's up!")
	timer.stop()
	if player.text == pick:
		print("Correct!")
		Jiho.play("correct")
		JihoGFReal.play("correct")
	else:
		print("Wrong!")
		error.play()
		Jiho.play("wrong")
		JihoGFReal.play("wrong")
		MainGame.lives -= 1
		
	MainGame.ID += 1
	MainGame.Passed += 1
	await get_tree().create_timer(3.0).timeout
	get_tree().change_scene_to_file("res://scenes/Game.tscn")
	
