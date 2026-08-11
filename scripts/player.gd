extends Area2D

@onready var laser_prefab = preload("res://prefabs/laser.tscn")
@onready var explosion_prefab = preload("res://prefabs/explosion.tscn")

signal player_killed #custom signal

var velocity = 8

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#movement
	if Input.is_action_pressed("player_down") and position.y < 600:
		position.y += velocity
	if Input.is_action_pressed("player_up") and position.y > 50:
		position.y -= velocity
	if Input.is_action_pressed("player_left") and position.x > 50:
		position.x -= velocity
	if Input.is_action_pressed("player_right") and position.x < 400:
		position.x += velocity
	
	if Input.is_action_just_pressed("player_fire"):
		#make a laser
		var laser = laser_prefab.instantiate()
		$AudioStreamPlayer.play()
		laser.position = position
		get_parent().add_child(laser)
		


func _on_area_entered(area: Area2D) -> void:
	if area is enemy_laser:
		var explosion = explosion_prefab.instantiate()
		explosion.position = position
		get_parent().add_child(explosion)
		queue_free()
		player_killed.emit()
		
