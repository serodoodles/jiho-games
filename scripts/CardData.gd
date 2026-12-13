extends Node

@export var card_ID: int = 0
@onready var answer = $"../../GameManager"


func _on_input_event(_viewport: Node, _event: InputEvent, _shape_idx: int) -> void:
	if Input.is_action_just_pressed('mouse_click'):
		if answer.started == true:
			answer.pick = card_ID
			print('clicked!')
			answer.check_answer()
