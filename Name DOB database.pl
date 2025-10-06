% Database with Name and Date of Birth
person(john, date(15, 3, 1990)).
person(mary, date(22, 7, 1985)).
person(bob, date(8, 12, 1992)).
person(alice, date(5, 1, 1988)).
person(charlie, date(30, 9, 1995)).

% Calculate age
age(Name, Age) :-
    person(Name, date(Day, Month, Year)),
    current_year(2024),
    Age is 2024 - Year.

current_year(2024).

% Find people born in specific year
born_in_year(Year, Name) :-
    person(Name, date(_, _, Year)).

% Find people older than given age
older_than(MinAge, Name) :-
    age(Name, Age),
    Age > MinAge.

% Query examples
test_database :-
    write('People in database:'), nl,
    person(Name, DOB),
    write(Name), write(' - '), write(DOB), nl,
    fail.
test_database :-
    nl, write('Ages:'), nl,
    age(Name, Age),
    write(Name), write(' is '), write(Age), write(' years old'), nl,
    fail.
test_database.

% Run test
:- test_database.