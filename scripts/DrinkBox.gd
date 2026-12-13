extends Area2D

@onready var game = $"../GameManager"
@export var ID = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass 


func _on_mouse_entered() -> void:
	game.idk = ID
