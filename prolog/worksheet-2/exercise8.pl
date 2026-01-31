% Red Bull Air Race Revisited

:- ensure_loaded('../worksheet-1/exercise3.pl').

% a)
most_gates(X):-
	gates(X,G),
	\+ (gates(_,G1), G1 > G).

% b)
least_gates(X):-
	gates(X,G),
	\+ (gates(_,G1), G1 < G).

% c)
gate_diff(X):-
	most_gates(A),
	least_gates(B),
	gates(A,A1),
	gates(B,B1),
	X is A1 - B1.

% d)
same_team(X,Y):-
	pilot(X),
	pilot(Y),
	belongs(X,T1),
	belongs(Y,T2),
	T1 == T2,
	X \= Y.

% e)
is_from_winning_team(P,C):-
	pilotWon(Winner, C),
	belongs(Winner, Team),
	belongs(P, Team),
	pilot(P).
