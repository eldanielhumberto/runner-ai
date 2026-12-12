# Runner AI (Neuroevolution in Godot)

Visualization of agents learning to avoid obstacles through neuroevolution (artificial neural networks).

## 1. How it work

Instead of programming fixed rules for jumping, each agent makes real-time decisions based on a neural network that evolves generation after generation.

<p align="center">
  <img src="./assets/screenshot_diagram.png" alt="screenshot_diagram" width="60%" />
</p>

## 2. Evolutionary cycle

- Agents compete simultaneously in each round without colliding with one another.
- Each agent accumulates a score as it survives and overcomes obstacles.
- When all agents in a round have perished, the "brain" with the highest fitness is selected and saved to Globals.
- Upon restarting the round, the new agents clone the weights and biases of the best-performing brain and apply small, random variations to explore better jump timings.

## 3. Environment and Dynamic Difficulty

- Players check the active nodes in the "obstacle" group to calculate the distance to the nearest obstacle.
- The generation timer’s wait time varies after each obstacle, preventing agents from memorizing a fixed rhythm and forcing them to react based on the actual distance.
