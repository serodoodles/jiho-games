extends AnimatedSprite2D

@onready var game = $"../GameManager"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	frame = 0
	game.idk = 1


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	LinaPosition()
	
func LinaPosition():
	if game.idk == 0:
		position.x = 132.0
	elif game.idk == 1:
		position.x = 544.0
	else:
		position.x = 970.0
