extends Node

var num1 = 0
var num2 = 0
var ans = 0
var type = 1
@onready var timer: Timer = $"../Timer"
@onready var player = $"../answer"
@onready var math = $"../question"
@onready var Jiho = $"../Jiho"
@onready var Ayun = $"../Ayun"
@onready var error = $"../Error"

func _ready() -> void:
	type = int(randf_range(1, 4))
	num1 = int(randf_range(1,10))
	num2 = int(randf_range(1,10))
	if type == 1:
		ans = num1 + num2
		math.text = str(num1, " + ", num2, " = ?")
	elif type == 2:
		ans = num1 - num2
		math.text = str(num1, " - ", num2, " = ?")
	elif type == 3:
		ans = num1 * num2
		math.text = str(num1, " X ", num2, " = ?")
	else:
		ans = num1 / num2
		math.text = str(num1, " / ", num2, " = ?")
	timer.wait_time = MainGame.MWA_time
	timer.start()
	Jiho.play("idle")
	Ayun.play("idle")
	print("start!")


func _on_timer_timeout() -> void:
	print("time's up!")
	timer.stop()
	var ans2 = str(ans)
	if player.text == ans2:
		Jiho.play("correct")
		Ayun.play("correct")
		print("Correct!")
	else:
		Jiho.play("wrong")
		Ayun.play("wrong")
		print("Wrong!")
		error.play()
		MainGame.lives -= 1
		
	MainGame.ID += 1
	MainGame.Passed += 1
	await get_tree().create_timer(3.0).timeout
	get_tree().change_scene_to_file("res://scenes/Game.tscn")
	
