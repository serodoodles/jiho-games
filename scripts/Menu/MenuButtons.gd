extends Button

@export var ID = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_pressed() -> void:
	if ID == 0:
		Music.stop()
		Music.play_music(1)
		get_tree().change_scene_to_file("res://scenes/Game.tscn")
	elif ID == 1:
		get_tree().change_scene_to_file("res://scenes/Gallery.tscn")
	elif ID == 2:
		get_tree().change_scene_to_file("res://scenes/Credits.tscn")
	elif ID == 3:
		get_tree().quit()
