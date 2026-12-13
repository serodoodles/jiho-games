extends Sprite2D

@onready var game = $"../GameManager"
var cola = load("res://sprites/SD/SD_Drinks_0.png")
var soda = load("res://sprites/SD/SD_Drinks_1.png")
var orange = load("res://sprites/SD/SD_Drinks_2.png")

func _ready() -> void:
	pass


func _process(_delta: float) -> void:
	inv()
	
func inv():
	if game.inventory == 0:
		show()
		texture = cola
	elif game.inventory == 1:
		show()
		texture = soda
	elif game.inventory == 2:
		show()
		texture = orange
	elif game.inventory == -1:
		hide()
		texture = cola
