% Family tree database
parent(john, mary).
parent(john, bob).
parent(susan, mary).
parent(susan, bob).
parent(mary, alice).
parent(mary, charlie).
parent(bob, david).

male(john).
male(bob).
male(charlie).
male(david).

female(susan).
female(mary).
female(alice).

% Family relationships
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).

grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

aunt(X, Y) :- female(X), sibling(X, Z), parent(Z, Y).
uncle(X, Y) :- male(X), sibling(X, Z), parent(Z, Y).

% Test family relationships
test_family :-
    write('Fathers:'), nl,
    father(Father, Child),
    write(Father), write(' is father of '), write(Child), nl,
    fail.
test_family :-
    nl, write('Grandparents:'), nl,
    grandparent(GP, GC),
    write(GP), write(' is grandparent of '), write(GC), nl,
    fail.
test_family.

:- test_family.