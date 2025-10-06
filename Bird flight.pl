% Bird flight database
bird(sparrow).
bird(eagle).
bird(penguin).
bird(ostrich).
bird(parrot).
bird(kiwi).

% Flight capabilities
can_fly(sparrow).
can_fly(eagle).
can_fly(parrot).

cannot_fly(penguin).
cannot_fly(ostrich).
cannot_fly(kiwi).

% Flight check predicate
flight_ability(Bird, can_fly) :-
    bird(Bird),
    can_fly(Bird).

flight_ability(Bird, cannot_fly) :-
    bird(Bird),
    cannot_fly(Bird).

% Query specific bird
check_bird_flight(Bird) :-
    flight_ability(Bird, Ability),
    write(Bird), write(' '), write(Ability), nl.

% Test all birds
test_birds :-
    write('Bird flight abilities:'), nl,
    bird(Bird),
    check_bird_flight(Bird),
    fail.
test_birds.

:- test_birds.