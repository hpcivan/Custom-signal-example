extends Area2D
class_name enemy

@export var velocity = 2
@onready var explosion_prefab = preload("res://prefabs/explosion.tscn")
@onready var laser_prefab = preload("res://prefabs/enemy_laser.tscn")

signal enemy_killed #custom signal

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x -= velocity


func _on_area_entered(area: Area2D) -> void:
	if area is laser:
		print(area.name)
		var explosion = explosion_prefab.instantiate()
		#var explosion = cpu_explosion_prefab.instantiate()
		explosion.position = position #creates explosion at enemy pos
		get_parent().add_child(explosion) #attaches explosion to the game scence space, rather than enemy

		queue_free() #removes enemy
		area.queue_free() #removes laser
		enemy_killed.emit() #emits custom signal. 
		#don't have to worry about what is listening


func _on_laser_spawn_timer_timeout() -> void:
	var laser = laser_prefab.instantiate()
	laser.position = position
	get_parent().add_child(laser)
	 # Replace with function body.
