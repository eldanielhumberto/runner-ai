class_name Player
extends CharacterBody2D

const SPEED: float = 300.0
const JUMP_VELOCITY: float = -450.0

var fitness: int = 0
var is_dead: bool = false

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("ui_accept") and is_on_floor() and not is_dead:
		velocity.y = JUMP_VELOCITY

	move_and_slide()

func _on_area_area_entered(area: Area2D) -> void:
	fitness += 1
	print(fitness)
