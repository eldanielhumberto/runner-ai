extends Node2D

@onready var increase_difficulty_time: Timer = $IncreaseDifficultyTime
@onready var spawn_timer: Timer = $ObstacleSpawnTimer
@onready var obstacle_spawn_pos: Marker2D = $ObstacleSpawnPosition

@onready var generation_text: Label = $CanvasLayer/Control/Label
@onready var best_text: Label = $CanvasLayer/Control/BestLabel

var obstacle_scene: PackedScene = load("res://scenes/obstacle.tscn")

func _ready() -> void:
	randomize()
	generation_text.text = "Generation: " + str(Globals.generation)

func _process(_delta: float) -> void:
	var players: Array[Node] = get_tree().get_nodes_in_group("player")
	var dead_count: int = 0
	var count: int = 0
	
	for player in players:
		count += 1
		if player.is_dead:
			dead_count += 1
			count -= 1

	best_text.text = "Count: " + str(count)
	if dead_count == players.size():
		for player in players:
			if player.best > Globals.best:
				Globals.best = player.best
				Globals.best_brain = player.brain
	
		Globals.generation += 1
		get_tree().reload_current_scene()
		

func _on_obstacle_spawn_timer_timeout() -> void:
	var new_obstacle:Area2D = obstacle_scene.instantiate()
	new_obstacle.position = Vector2(obstacle_spawn_pos.position.x, obstacle_spawn_pos.position.y)
	add_child(new_obstacle)	
	
	spawn_timer.wait_time = randf_range(1.0, 2.0)

func _on_increase_difficulty_time_timeout() -> void:
	Globals.game_speed += 10
	increase_difficulty_time.wait_time -= 0.9
	
