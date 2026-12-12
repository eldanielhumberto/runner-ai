class_name NeuralNetwork

var input_neurons: int = 2
var hidden_neurons: int = 4
var output_neurons: int = 1

var hidden_input_weights: Array[Array] = []
var hidden_layer_to_output_weights: Array[float] = []
var hidden_layer_biases: Array[float] = []

var output_bias: float

func _init() -> void:
	for i in range(hidden_neurons):
		var row: Array[float] = []
		for j in range(input_neurons):
			var n: float = randf_range(-1.0, 1.0)
			row.append(n)
		hidden_input_weights.append(row)
	
	for i in range(hidden_neurons):
		var n: float = randf_range(-1.0, 1.0)
		hidden_layer_biases.append(n)

	for i in range(hidden_neurons):
		var n: float = randf_range(-1.0, 1.0)
		hidden_layer_to_output_weights.append(n)

	output_bias = randf_range(-1.0, 1.0)

# input: [distance, velocity]
func forward(input: Array[float]) -> float:
	var hidden_outputs: Array[float] = []
	for i in range(hidden_neurons):
		var sum: float = hidden_layer_biases[i]
		for j in range(input_neurons):
			sum += input[j] * hidden_input_weights[i][j]
		
		var activated: float = max(0.0, sum)
		hidden_outputs.append(activated)
	
	
	var output_sum: float = output_bias
	for i in range(hidden_outputs.size()):
		output_sum += hidden_outputs[i] * hidden_layer_to_output_weights[i]

	return tanh(output_sum)

func clone() -> NeuralNetwork:
	var copy: NeuralNetwork = NeuralNetwork.new()
	for i in range(hidden_neurons):
		var row: Array[float] = []
		for j in range(input_neurons):
			var n: float = randf_range(-1.0, 1.0)
			row.append(n)
		
		copy.hidden_input_weights.append(row)

	for i in range(hidden_neurons):
		var n: float = randf_range(-1.0, 1.0)
		copy.hidden_layer_biases.append(n)

	for i in range(hidden_neurons):
		var n: float = randf_range(-1.0, 1.0)
		copy.hidden_layer_to_output_weights.append(n)

	copy.output_bias = output_bias
	
	return copy

func mutate(mutation_rate: float, mutation_strength: float) -> void:
	for i in range(hidden_neurons):
		for j in range(input_neurons):
			if randf() < mutation_rate:
				hidden_input_weights[i][j] += randf_range(-mutation_strength, mutation_strength)

	for i in range(hidden_neurons):
		if randf() < mutation_rate:
			hidden_layer_biases[i] += randf_range(-mutation_strength, mutation_strength)

	for i in range(hidden_neurons):
		if randf() < mutation_rate:
			hidden_layer_to_output_weights[i] += randf_range(-mutation_strength, mutation_strength)

	if randf() < mutation_rate:
		output_bias += randf_range(-mutation_strength, mutation_strength)