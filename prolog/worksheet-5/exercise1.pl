% Family Relations Reloaded

:- ensure_loaded('../worksheet-1/exercise1.pl').

% a)
children(P,C):-
	findall(Child,parent(P,Child),C).

% b)
children_of([],[]).
children_of([H|T],[H-Children|R]) :-
	findall(Child, parent(H,Child), Children),
	children_of(T,R).

% c)
family(F):-
	findall(Person, (male(Person); female(Person)), F).

% d)
couple(X-Y):-
	parent(X,A),
	parent(Y,A),
	X @< Y.

% e)
couples(R):-
	setof(Couple,couple(Couple),R).

% f)
spouse_children(P,Y/Children):-
	(couple(P-Y) ; couple(Y-P)),
	findall(Child,(parent(P,Child),parent(Y,Child)),Children).

% g)
immediate_family(P,A-B):-
	findall(Parent,parent(Parent,P),A),
	setof(SC,spouse_children(P,SC),B).

% h)
parents_of_two(P):-
	setof(Person,A^B^(parent(Person,A),parent(Person,B), A @< B),P).