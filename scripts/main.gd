extends Node2D

@onready var obstacle_spawn_pos: Marker2D = $ObstacleSpawnPosition
var obstacle_scene: PackedScene = load("res://scenes/obstacle.tscn")

func _on_obstacle_spawn_timer_timeout() -> void:
	var new_obstacle:Area2D = obstacle_scene.instantiate()
	new_obstacle.position = Vector2(obstacle_spawn_pos.position.x, obstacle_spawn_pos.position.y)
	add_child(new_obstacle)	
