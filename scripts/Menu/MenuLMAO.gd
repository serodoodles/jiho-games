extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Music.play_music(0)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_h_scroll_bar_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), linear_to_db(value))
