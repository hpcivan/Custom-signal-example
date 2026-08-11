extends Area2D
class_name laser
@export var velocity = 25


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x += velocity
	if position.x > 1200:
		queue_free()
