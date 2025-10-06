% Planets Database
planet(mercury, 0.39, 88, rocky).
planet(venus, 0.72, 225, rocky).
planet(earth, 1.0, 365, rocky).
planet(mars, 1.52, 687, rocky).
planet(jupiter, 5.2, 4333, gas_giant).
planet(saturn, 9.5, 10759, gas_giant).
planet(uranus, 19.2, 30687, ice_giant).
planet(neptune, 30.1, 60190, ice_giant).

% Distance from sun (AU), orbital period (days), type

% Find planets by type
planets_of_type(Type, Name) :-
    planet(Name, _, _, Type).

% Find planets closer than distance
closer_than(Distance, Name) :-
    planet(Name, Dist, _, _),
    Dist < Distance.

% Find planets with orbital period less than days
faster_orbit(Days, Name) :-
    planet(Name, _, Period, _),
    Period < Days.

% Test queries
test_planets :-
    write('Rocky planets:'), nl,
    planets_of_type(rocky, Planet),
    write('- '), write(Planet), nl,
    fail.
test_planets :-
    nl, write('Planets closer than 2 AU:'), nl,
    closer_than(2, Planet),
    write('- '), write(Planet), nl,
    fail.
test_planets.

:- test_planets.