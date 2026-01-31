% Append, The Powerful

% a)
list_append([],L2,L2).
list_append([H|T],L2,[H|T3]):-
	list_append(T,L2,T3).

% b)
list_member(Elem, [H|T]):-
	append(_, [Elem|_], [H|T]).

% c)
list_last([H|T],Last):-
	append(_,[Last],[H|T]).

% d)
list_nth(N,List,Elem):-
	integer(N),
	N > 0,
	N1 is N-1,
	length(Prefix,N1),
	append(Prefix,[Elem|_],List).

% e)
list_append([], []).
list_append([L|Ls], R) :-
	list_append(Ls, Rt),
	append(L, Rt, R).

% f)
list_del([H|T],Elem,R):-
	append(Prefix, [Elem|Suffix], [H|T]),
	append(Prefix, Suffix, R).

% *** rever a partir de aqui
% g)
list_before(First, Second, List) :-
	append(_, [First|Rest], List),
	append(_, [Second|_], Rest).

% h)
list_replace_one(X, Y, List1, List2) :-
	append(Prefix, [X|Suffix], List1),
	append(Prefix, [Y|Suffix], List2).

% i)
list_repeated(X, List) :-
	append(_, [X|Rest], List),
	append(_, [X|_], Rest).

% j)
list_slice(List1, Index, Size, List2) :-
	integer(Index), Index > 0,
	integer(Size), Size >= 0,
	PreLen is Index - 1,
	length(Prefix, PreLen),
	append(Prefix, Rest, List1),
	length(List2, Size),
	append(List2, _, Rest).

% k)
list_shift_rotate([], _, []).
list_shift_rotate([H|T], N, List2) :-
	length([H|T], Len),
	integer(N),
	Nmod is N mod Len,
	length(Prefix, Nmod),
	append(Prefix, Suffix, [H|T]),
	append(Suffix, Prefix, List2).