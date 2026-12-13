extends AnimatedSprite2D

@export var life_ID: int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if life_ID <= MainGame.lives:
		play("idle")
	else:
		play("dead")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
