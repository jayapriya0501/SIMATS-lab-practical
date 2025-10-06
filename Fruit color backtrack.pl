% Fruit and color database with backtracking
fruit_color(apple, red).
fruit_color(apple, green).
fruit_color(apple, yellow).
fruit_color(banana, yellow).
fruit_color(orange, orange).
fruit_color(grape, purple).
fruit_color(grape, green).
fruit_color(strawberry, red).

% Find all colors of a fruit
all_colors(Fruit) :-
    write('Colors of '), write(Fruit), write(': '),
    fruit_color(Fruit, Color),
    write(Color), write(' '),
    fail.
all_colors(_) :- nl.

% Find all fruits of a color
fruits_of_color(Color) :-
    write('Fruits that are '), write(Color), write(': '),
    fruit_color(Fruit, Color),
    write(Fruit), write(' '),
    fail.
fruits_of_color(_) :- nl.

% Backtracking example
backtrack_example :-
    fruit_color(Fruit, Color),
    write('Found: '), write(Fruit), write(' is '), write(Color), nl,
    fail.
backtrack_example :- write('Backtracking complete'), nl.

% Test backtracking
test_backtrack :-
    all_colors(apple),
    fruits_of_color(red),
    backtrack_example.

:- test_backtrack.