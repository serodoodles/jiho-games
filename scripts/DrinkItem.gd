extends Area2D

@export var drink_ID: int = 0
@onready var game = $"../../GameManager"


func _ready() -> void:
	pass

func _process(_delta: float) -> void:
	pass

func _input(_Event):
	if Input.is_action_just_pressed('mouse_click'):
		if game.inventory < 0:
			game.inventory = game.drinks[game.idk]
			hide()
			print("e")
				
func _on_input_event(_viewport: Node, _event: InputEvent, _shape_idx: int) -> void:
	pass
