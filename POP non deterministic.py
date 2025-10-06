import random

class NonDeterministicPOP:
    def __init__(self):
        self.stack = []
        self.choices = []
    
    def push(self, item):
        self.stack.append(item)
        print(f"Pushed: {item}")
    
    def non_deterministic_pop(self):
        if not self.stack:
            return None
        
        # Non-deterministic choice: pop from top or random position
        choice = random.choice(['top', 'random', 'bottom'])
        self.choices.append(choice)
        
        if choice == 'top':
            item = self.stack.pop()
            print(f"Popped from top: {item}")
        elif choice == 'random':
            if len(self.stack) > 1:
                idx = random.randint(0, len(self.stack) - 1)
                item = self.stack.pop(idx)
                print(f"Popped from position {idx}: {item}")
            else:
                item = self.stack.pop()
                print(f"Popped only item: {item}")
        else:  # bottom
            item = self.stack.pop(0)
            print(f"Popped from bottom: {item}")
        
        return item
    
    def display(self):
        print(f"Stack: {self.stack}")
    
    def backtrack(self):
        if self.choices:
            last_choice = self.choices.pop()
            print(f"Backtracking from choice: {last_choice}")
            return True
        return False

# Example usage
pop_system = NonDeterministicPOP()

# Push some items
for i in range(1, 6):
    pop_system.push(i)

pop_system.display()

# Non-deterministic pops
print("\nNon-deterministic pops:")
for _ in range(3):
    pop_system.non_deterministic_pop()
    pop_system.display()

# Backtrack
print("\nBacktracking:")
pop_system.backtrack()
pop_system.display()

print(f"Choice history: {pop_system.choices}")