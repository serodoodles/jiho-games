extends Node

var lives = 3
var ID = 0
var Passed = 0
var HCM_time: float = 16.0
var TWJ_time: float = 9.0
var SD_time: float = 13.0
var MWA_time: float = 12.0

func _ready() -> void:
	pass

func _process(_delta: float) -> void:
	if ID > 3:
		print("fixed!")
		ID = 0
		HCM_time = clamp(HCM_time - 2, 8.0, 16.0)
		TWJ_time = clamp(TWJ_time - 1, 5.0, 9.0)
		SD_time = clamp(SD_time - 2, 6.0, 13.0)
		MWA_time = clamp(SD_time - 2, 5.0, 12.0)
	else:
		pass
