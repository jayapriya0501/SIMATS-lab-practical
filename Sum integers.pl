% Sum integers from 1 to N
sum_to_n(0, 0).
sum_to_n(N, Sum) :-
    N > 0,
    N1 is N - 1,
    sum_to_n(N1, Sum1),
    Sum is N + Sum1.

% Alternative iterative approach
sum_iterative(N, Sum) :-
    sum_helper(N, 0, Sum).

sum_helper(0, Acc, Acc).
sum_helper(N, Acc, Sum) :-
    N > 0,
    Acc1 is Acc + N,
    N1 is N - 1,
    sum_helper(N1, Acc1, Sum).

% Query examples
test_sum :-
    sum_to_n(5, Sum1),
    write('Sum 1 to 5: '), write(Sum1), nl,
    sum_iterative(10, Sum2),
    write('Sum 1 to 10: '), write(Sum2), nl.

% Run test
:- test_sum.