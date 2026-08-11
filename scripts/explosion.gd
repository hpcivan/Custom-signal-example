extends Node2D

@onready var explosion: GPUParticles2D = $GPUParticles2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	explosion.restart() #to get around weird bug of one-shot not starting
