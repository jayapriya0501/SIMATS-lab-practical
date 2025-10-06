% Towers of Hanoi solver
hanoi(1, Source, Target, _) :-
    write('Move disk from '), write(Source),
    write(' to '), write(Target), nl.

hanoi(N, Source, Target, Auxiliary) :-
    N > 1,
    N1 is N - 1,
    hanoi(N1, Source, Auxiliary, Target),
    hanoi(1, Source, Target, Auxiliary),
    hanoi(N1, Auxiliary, Target, Source).

% Count moves
count_moves(1, 1).
count_moves(N, Moves) :-
    N > 1,
    N1 is N - 1,
    count_moves(N1, Moves1),
    Moves is 2 * Moves1 + 1.

% Test queries
test_hanoi :-
    write('Hanoi with 3 disks:'), nl,
    hanoi(3, left, right, middle),
    count_moves(3, Moves),
    write('Total moves: '), write(Moves), nl.

% Run test
:- test_hanoi.