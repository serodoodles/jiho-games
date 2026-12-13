extends AnimatedSprite2D

@onready var timer = $"../Timer"
var seconds = 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	frame = 0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	seconds = timer.time_left
	if seconds <= 3.0:
		frame = 1
	else:
		frame = 0
