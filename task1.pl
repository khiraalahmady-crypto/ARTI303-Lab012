
% Facts: Directed Graph

travel('Dammam', 'Qatif').
travel('Qatif', 'Madinah').
travel('Madinah', 'Makkah').
travel('Makkah', 'Madinah').
travel('Madinah', 'Taif').
travel('Madinah', 'Tabuk').
travel('Tabuk', 'Taif').
travel('Taif', 'Tabuk').
travel('Taif', 'Dammam').
travel('Dammam', 'Qatif').
travel('Dammam', 'Riyadh').
travel('Riyadh', 'Dammam').
travel('Riyadh', 'Makkah').
travel('Makkah', 'Riyadh').

% Rules: Finding Paths

go(From, To, Path) :-
    go(From, To, [From], P),
    reverse(P, Path).

go(X, X, P, P).

go(X, Y, Visited, Path) :-
    travel(X, Z),
    \+ member(Z, Visited),
    go(Z, Y, [Z|Visited], Path).
