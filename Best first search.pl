% Best First Search implementation
% Graph representation: edge(from, to, cost)
edge(a, b, 4).
edge(a, c, 2).
edge(b, d, 3).
edge(b, e, 6).
edge(c, f, 4).
edge(c, g, 5).
edge(d, h, 1).
edge(e, h, 2).

% Heuristic values (distance to goal h)
heuristic(a, 7).
heuristic(b, 6).
heuristic(c, 4).
heuristic(d, 2).
heuristic(e, 3).
heuristic(f, 4).
heuristic(g, 2).
heuristic(h, 0).

% Best first search
best_first_search(Start, Goal, Path) :-
    bfs([[Start]], Goal, Path).

bfs([[Goal|Path]|_], Goal, [Goal|Path]).
bfs([Path|Paths], Goal, Solution) :-
    extend_path(Path, NewPaths),
    append(Paths, NewPaths, AllPaths),
    sort_by_heuristic(AllPaths, Goal, SortedPaths),
    bfs(SortedPaths, Goal, Solution).

extend_path([Node|Path], NewPaths) :-
    findall([Next, Node|Path],
           (edge(Node, Next, _), \+ member(Next, [Node|Path])),
           NewPaths).

sort_by_heuristic(Paths, Goal, SortedPaths) :-
    map_list(add_heuristic(Goal), Paths, PathsWithH),
    sort(PathsWithH, SortedWithH),
    map_list(remove_heuristic, SortedWithH, SortedPaths).

add_heuristic(Goal, [Node|Path], h(H, [Node|Path])) :-
    heuristic(Node, H).

remove_heuristic(h(_, Path), Path).

% Test best first search
test_bfs :-
    best_first_search(a, h, Path),
    reverse(Path, Solution),
    write('Best first search path: '), write(Solution), nl.

:- test_bfs.