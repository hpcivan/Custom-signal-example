extends Node2D

#in charge of keeping score and spawning enemies

@onready var enemy_prefab = preload("res://prefabs/enemy.tscn")

var score = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	_update_ui() #doesn't actually do anything


func _on_enemy_timer_timeout() -> void:
	var enemy = enemy_prefab.instantiate()
	
	#set random position
	var rand_y = randi_range(30,610)
	enemy.position = Vector2(1200,rand_y)
	#connect to enemy killed signal emitted by enemy
	#may need to connect in other ways if object isn't being instantiated
	enemy.enemy_killed.connect(_on_enemy_killed)
	#add to the tree
	add_child(enemy)

func _on_enemy_killed():
	score += 50
	_update_ui()
	
func _update_ui():
	$game_ui/score_label.text = "Score: " + str(score)

func _on_player_player_killed() -> void:
	#start the timer
	$restart_timer.start()


func _on_restart_timer_timeout() -> void:
	get_tree().reload_current_scene()
