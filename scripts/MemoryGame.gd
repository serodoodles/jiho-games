extends Node

@onready var card1 = $"../Card1"
@onready var card2 = $"../Card2"
@onready var card3 = $"../Card3"
@onready var CardAnswer = $"../CardAnswer"
@onready var timer: Timer = $"../Timer"
@onready var Jiho = $"../Jiho"
@onready var Haeun = $"../Haeun"
@onready var sfx = $"../AudioStreamPlayer2D"
@onready var error = $"../Error"

var answer = 0
var pick = 0
var cards = [1,2,3,4,5,6]
var picked_cards = []
var started = false

var shape1 = load("res://sprites/HCM/cards/HCM_cards_0.png")
var shape2 = load("res://sprites/HCM/cards/HCM_cards_1.png")
var shape3 = load("res://sprites/HCM/cards/HCM_cards_2.png")
var shape4 = load("res://sprites/HCM/cards/HCM_cards_3.png")
var shape5 = load("res://sprites/HCM/cards/HCM_cards_4.png")
var shape6 = load("res://sprites/HCM/cards/HCM_cards_5.png")
var closed = load("res://sprites/HCM/cards/HCM_cards_6.png")

func _ready() -> void:
	picked_cards = cards.duplicate()
	picked_cards.shuffle()
	picked_cards.resize(3)
	answer = picked_cards.pick_random()
	print(picked_cards)
	get_card_sprites(card1, 0)
	get_card_sprites(card2, 1)	
	get_card_sprites(card3, 2)
	await get_tree().create_timer(3.0).timeout
	card1.texture = closed
	card2.texture = closed
	card3.texture = closed
	reveal_answer(CardAnswer)
	sfx.play()
	timer.wait_time = MainGame.HCM_time
	timer.start()
	started = true
	Jiho.play("idle")
	Haeun.play("idle")
	print("start!")

func _on_timer_timeout() -> void:
	print("time's up!")
	timer.stop()
	
func get_card_sprites(Card, ID):
	if picked_cards[ID] == 1:
		Card.texture = shape1
	elif picked_cards[ID] == 2:
		Card.texture = shape2
	elif picked_cards[ID] == 3:
		Card.texture = shape3
	elif picked_cards[ID] == 4:
		Card.texture = shape4
	elif picked_cards[ID] == 5:
		Card.texture = shape5
	elif picked_cards[ID] == 6:
		Card.texture = shape6
		
func reveal_answer(ans):
	if answer == 1:
		ans.texture = shape1
	elif answer == 2:
		ans.texture = shape2
	elif answer == 3:
		ans.texture = shape3
	elif answer == 4:
		ans.texture = shape4
	elif answer == 5:
		ans.texture = shape5
	elif answer == 6:
		ans.texture = shape6
		
func check_answer():
	if picked_cards[pick] == answer:
		Jiho.play("correct")
		Haeun.play("correct")
		print("correct!")
		timer.stop()
	else:
		Jiho.play("wrong")
		Haeun.play("wrong")
		print("wrong!!")
		error.play()
		timer.stop()
		MainGame.lives -= 1
		
	MainGame.ID += 1
	MainGame.Passed += 1
	await get_tree().create_timer(3.0).timeout
	if is_inside_tree():
		get_tree().change_scene_to_file("res://scenes/Game.tscn")
		
