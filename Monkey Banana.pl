% Monkey Banana Problem
% State: monkey_pos, box_pos, monkey_on_box, has_banana

% Initial state
initial_state(state(door, door, floor, no)).

% Goal state
goal_state(state(_, _, box, yes)).

% Actions
action(state(Pos, Pos, floor, no), climb, state(Pos, Pos, box, no)).
action(state(Pos1, Pos2, floor, no), walk(Pos3), state(Pos3, Pos2, floor, no)).
action(state(Pos, Pos, floor, no), push(Pos2), state(Pos2, Pos2, floor, no)).
action(state(middle, middle, box, no), grab, state(middle, middle, box, yes)).

% Solve monkey banana problem
solve_monkey(State, []) :- goal_state(State).
solve_monkey(State, [Action|Actions]) :-
    action(State, Action, NextState),
    solve_monkey(NextState, Actions).

% Test query
test_monkey :-
    initial_state(Start),
    solve_monkey(Start, Solution),
    write('Solution: '), write(Solution), nl.

% Run test
:- test_monkey.