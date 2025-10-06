import numpy as np
import random

class MazeEnvironment:
    def __init__(self):
        self.maze = np.array([
            [0, 0, 0, 1],
            [0, 1, 0, 0],
            [0, 0, 0, 1],
            [1, 0, 0, 2]  # 2 is goal
        ])
        self.start = (0, 0)
        self.goal = (3, 3)
        self.reset()
    
    def reset(self):
        self.pos = self.start
        return self.pos
    
    def step(self, action):  # 0:up, 1:right, 2:down, 3:left
        moves = [(-1, 0), (0, 1), (1, 0), (0, -1)]
        new_pos = (self.pos[0] + moves[action][0], self.pos[1] + moves[action][1])
        
        if (0 <= new_pos[0] < 4 and 0 <= new_pos[1] < 4 and 
            self.maze[new_pos] != 1):
            self.pos = new_pos
        
        reward = 100 if self.pos == self.goal else -1
        done = self.pos == self.goal
        return self.pos, reward, done

class RobotAgent:
    def __init__(self, learning_rate=0.1, discount=0.9, epsilon=0.1):
        self.q_table = {}
        self.lr = learning_rate
        self.gamma = discount
        self.epsilon = epsilon
    
    def get_q_value(self, state, action):
        return self.q_table.get((state, action), 0.0)
    
    def choose_action(self, state):
        if random.random() < self.epsilon:
            return random.randint(0, 3)
        q_values = [self.get_q_value(state, a) for a in range(4)]
        return q_values.index(max(q_values))
    
    def update(self, state, action, reward, next_state):
        old_q = self.get_q_value(state, action)
        next_max = max([self.get_q_value(next_state, a) for a in range(4)])
        new_q = old_q + self.lr * (reward + self.gamma * next_max - old_q)
        self.q_table[(state, action)] = new_q

# Training
env = MazeEnvironment()
robot = RobotAgent()

for episode in range(500):
    state = env.reset()
    while True:
        action = robot.choose_action(state)
        next_state, reward, done = env.step(action)
        robot.update(state, action, reward, next_state)
        state = next_state
        if done: break

print("Robot navigation training completed!")
print(f"Learned {len(robot.q_table)} state-action pairs")