% List Manipulation

% a)
invert(L,R):-
	invert_acc(L, [], R).

invert_acc([], Acc, Acc).
invert_acc([H|T], Acc, R):-
	invert_acc(T, [H|Acc], R).

% b)
del_one(_, [], []).

del_one(Elem, [Elem|T], T).

del_one(Elem, [H|T], [H|R]) :-
	H \= Elem,
	del_one(Elem, T, R).

% c)
del_all(_, [], []).

del_all(Elem, [Elem|T], R) :-
	del_all(Elem, T, R).

del_all(Elem, [H|T], [H|R]) :-
	H \= Elem,
	del_all(Elem, T, R).

% d)
del_all_list([], L, L).

del_all_list([H|T], L, R):-
	del_all(H, L, L1),
	del_all_list(T, L1, R).

% e)
del_dups([],[]).
del_dups([H|T],[H|R]):-
	del_all(H,T,S),
	del_dups(S,R).

% f)
list_perm([], []).
list_perm(L1, [H|T]) :-
	del_one(H, L1, L1R),
	list_perm(L1R, T).

% g)
replicate(0,_,[]).
replicate(A, Elem, [Elem|R]) :-
	A > 0,
	A1 is A - 1,
	replicate(A1, Elem, R).

% h)
intersperse(_, [], []).
intersperse(_, [X], [X]).
intersperse(Elem, [H|T], [H,Elem|R]) :-
	T \= [],
	intersperse(Elem, T, R).

% i)
insert_elem(0,B,A,[A|B]).
insert_elem(I,[H|T],Elem,[H|R]):-
	I > 0,
	I1 is I - 1,
	insert_elem(I1,T,Elem,R).

% j)
delete_elem(0,[A|B],A,B).
delete_elem(I,[H|T],Elem,[H|R]):-
	I > 0,
	I1 is I - 1,
	delete_elem(I1,T,Elem,R).

elem_at(0,[A|B],A,B).
elem_at(0,B,A,[A|B]).
elem_at(I,[H|T],Elem,[H|R]):-
	I > 0,
	I1 is I - 1,
	elem_at(I1,T,Elem,R).

% k)
replace([Old|T],0,Old,New,[New|T]).
replace([H|T],I,Old,New,[H|R]):-
	I > 0,
	I1 is I - 1,
	replace(T,I1,Old,New,R).
	