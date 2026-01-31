% Family Relations Revisited

:- ensure_loaded('../worksheet-1/exercise1.pl').

% a)
ancestor_of(X,Y):-
	parent(X,Y).
ancestor_of(X,Y):-
	parent(X,Z),
	ancestor_of(Z,Y).

% b)
descendant_of(X,Y):-
	parent(Y,X).
descendant_of(X,Y):-
	parent(Y,Z),
	descendant_of(X,Z).

% c)
marriage_years(X,Y,Years):-
	marriage(X,Y,S,E),
	E \= present,
	Years is E - S.

% d)

% i.
% descendant_of(X,gloria), \+ descendant_of(X,jay).

% ii.
% ancestor_of(X,haley), ancestor_of(X,lily).

% iii.
% marriage(X, dede,_,_), marriage(X, gloria,_,_).

% e)
born(jay, 1946-5-23).
born(claire, 1970-11-13).
born(mitchell, 1973-7-10).

% i.
before(X,Y):-
	X @< Y.

% ii.
older(X,Y,Older) :-
	X \== Y,
	X @< Y,
	born(Older, D),
	D @>= X, D @=< Y,
	\+ ( born(_, D2), D2 @>= X, D2 @=< Y, D2 @< D ).

% iii.
oldest(X):-
	born(X,D),
	\+ (born(_,D1), D > D1).