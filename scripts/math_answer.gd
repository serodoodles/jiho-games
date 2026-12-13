extends Label

var response = ""


func _ready() -> void:
	text = ""

func _process(_delta: float) -> void:
	text = response


func _unhandled_key_input(input_event: InputEvent) -> void:
	if input_event is InputEventKey:
		if input_event.pressed and input_event.keycode == KEY_0:
			response += "0"
		elif input_event.pressed and input_event.keycode == KEY_1:
			response += "1"
		elif input_event.pressed and input_event.keycode == KEY_2:
			response += "2"
		elif input_event.pressed and input_event.keycode == KEY_3:
			response += "3"
		elif input_event.pressed and input_event.keycode == KEY_4:
			response += "4"
		elif input_event.pressed and input_event.keycode == KEY_5:
			response += "5"
		elif input_event.pressed and input_event.keycode == KEY_6:
			response += "6"
		elif input_event.pressed and input_event.keycode == KEY_7:
			response += "7"
		elif input_event.pressed and input_event.keycode == KEY_8:
			response += "8"
		elif input_event.pressed and input_event.keycode == KEY_9:
			response += "9"
		elif input_event.pressed and input_event.keycode == KEY_MINUS:
			response += "-"
