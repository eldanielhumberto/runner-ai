class_name Player
extends CharacterBody2D

const SPEED: float = 300.0
const JUMP_VELOCITY: float = -460.0

var brain: NeuralNetwork
var jump_value: float = 0.0

var best: int = 0
var is_dead: bool = false

func _ready() -> void:
	if Globals.best_brain:
		brain = Globals.best_brain.clone()
		brain.mutate(0.2, 0.2)
	else:
		brain = NeuralNetwork.new()

func _physics_process(delta: float) -> void:
	
	var obstacles: Array[Node] = get_tree().get_nodes_in_group("obstacle")
	var min_dx: float = 800.0
	for obstacle in obstacles:
		if not is_instance_valid(obstacle): continue
		
		var dx: float = obstacle.position.x - position.x
		if dx < 0: continue
		if dx < min_dx: min_dx = dx
	
	var values: Array[float] = [min_dx / 800.0, Globals.game_speed / 800.0]
	jump_value = brain.forward(values)
	
	if not is_on_floor():
		velocity += get_gravity() * delta

	if jump_value > 0.0 and is_on_floor() and not is_dead:
		velocity.y = JUMP_VELOCITY

	move_and_slide()

func _on_area_area_entered(area: Area2D) -> void:
	if area.is_in_group("obstacle"):
		if not is_dead:
			best += 1
			print("Best: " + str(best))
