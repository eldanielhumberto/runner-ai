class_name Obstacle
extends Area2D

func _physics_process(delta: float) -> void:
	position += Vector2.LEFT * Globals.game_speed * delta

func _on_visible_on_screen_screen_exited() -> void:
	queue_free()

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		body.is_dead = true
		body.visible = false