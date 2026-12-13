extends AudioStreamPlayer2D

const main_menu = preload("res://sounds/songs/653811__code_box__shaky-platforms.ogg")
const microgames = preload("res://sounds/songs/607126__souljaunit__soulja-unit-broken-tune-06.ogg")

func _ready() -> void:
	pass


func play_music(ID):
	if ID == 0:
		stream = main_menu
		play()
	elif ID == 1:
		stream = microgames
		play()
