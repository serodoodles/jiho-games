extends Node

var idk: int = 0

var cola = load("res://sprites/SD/SD_Drinks_0.png")
var soda = load("res://sprites/SD/SD_Drinks_1.png")
var orange = load("res://sprites/SD/SD_Drinks_2.png")
var inventory = -1
var quota = 3

var drinks = [0, 1, 2]
var boxes = [0, 1, 2]

@onready var drink1 = $"../Drink1"
@onready var drink2 = $"../Drink2"
@onready var drink3 = $"../Drink3"
@onready var timer: Timer = $"../Timer"
@onready var drink1E = $"../Drink1/Area2D"
@onready var drink2E = $"../Drink2/Area2D"
@onready var drink3E = $"../Drink3/Area2D"
@onready var lina = $"../Lina"
@onready var error = $"../Error"

func _ready() -> void:
	drinks.shuffle()
	drink_texture(drink1, 0)
	drink_texture(drink2, 1)
	drink_texture(drink3, 2)
	print(drinks)
	drink1E.drink_ID = drinks[0]
	drink2E.drink_ID = drinks[1]
	drink3E.drink_ID = drinks[2]
	timer.wait_time = MainGame.SD_time
	lina.set_process(true)
	timer.start()


func _process(_delta: float) -> void:
	pass

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed('mouse_click'):
		if inventory != -1:
			if inventory == boxes[idk]:
				quota -= 1
				print("correct!", inventory, quota)
				lina.play("correct")
				await get_tree().create_timer(0.2).timeout
				inventory = -1
			else:
				lina.play("wrong")
				lina.set_process(false)

func _on_timer_timeout() -> void:
	if quota > 0:
		MainGame.lives -= 1
		lina.play("wrong")
		#lina.set_process(false)
		error.play()
		print("You have failed the challenge!!")
	else:
		print("yay")
		
	MainGame.ID += 1
	MainGame.Passed += 1
	await get_tree().create_timer(3.0).timeout
	get_tree().change_scene_to_file("res://scenes/Game.tscn")
	
func drink_texture(node, ID):
	if drinks[ID] == 0:
		node.texture = cola
	elif drinks[ID] == 1:
		node.texture = soda
	else:
		node.texture = orange
