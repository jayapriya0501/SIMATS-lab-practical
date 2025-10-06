import numpy as np
import random

class QLearning:
    def __init__(self, states, actions, learning_rate=0.1, discount=0.9, epsilon=0.1):
        self.q_table = np.zeros((states, actions))
        self.lr = learning_rate
        self.gamma = discount
        self.epsilon = epsilon
    
    def choose_action(self, state):
        if random.random() < self.epsilon:
            return random.randint(0, self.q_table.shape[1] - 1)
        return np.argmax(self.q_table[state])
    
    def update(self, state, action, reward, next_state):
        best_next = np.max(self.q_table[next_state])
        self.q_table[state, action] += self.lr * (reward + self.gamma * best_next - self.q_table[state, action])

# Simple grid world environment
class GridWorld:
    def __init__(self, size=4):
        self.size = size
        self.goal = size * size - 1
        self.reset()
    
    def reset(self):
        self.state = 0
        return self.state
    
    def step(self, action):  # 0:right, 1:down, 2:left, 3:up
        row, col = self.state // self.size, self.state % self.size
        if action == 0 and col < self.size - 1: col += 1
        elif action == 1 and row < self.size - 1: row += 1
        elif action == 2 and col > 0: col -= 1
        elif action == 3 and row > 0: row -= 1
        
        self.state = row * self.size + col
        reward = 10 if self.state == self.goal else -1
        done = self.state == self.goal
        return self.state, reward, done

# Training
env = GridWorld()
agent = QLearning(16, 4)

for episode in range(1000):
    state = env.reset()
    while True:
        action = agent.choose_action(state)
        next_state, reward, done = env.step(action)
        agent.update(state, action, reward, next_state)
        state = next_state
        if done: break

print("Q-Learning completed!")
print("Optimal path from start:")
state = 0
path = [state]
while state != 15:
    action = np.argmax(agent.q_table[state])
    state, _, _ = env.step(action)
    path.append(state)
print(path)