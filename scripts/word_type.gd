extends Label

var response = ""
var keys = {KEY_A: "A", KEY_B: "B", KEY_C: "C", KEY_D: "D", KEY_E: "E", KEY_F: "F", KEY_G: "G", KEY_H: "H", KEY_I: "I", KEY_J: "J", KEY_K: "K", KEY_L: "L", KEY_M: "M", KEY_N: "N", KEY_O: "O", KEY_P: "P", KEY_Q: "Q", KEY_R: "R", KEY_S: "S", KEY_T: "T", KEY_U: "U", KEY_V: "V", KEY_W: "W", KEY_X: "X", KEY_Y: "Y" ,KEY_Z: "Z"}
var e = ""
func _ready() -> void:
	text = ""

func _process(_delta: float) -> void:
	text = response


func _unhandled_key_input(input_event: InputEvent) -> void:
	if input_event is InputEventKey:
		if input_event.pressed and input_event.keycode in keys:
			e = str(OS.get_keycode_string(input_event.keycode))
			response += e
