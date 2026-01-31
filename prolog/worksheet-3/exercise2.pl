% Recursion over Lists

% a)
list_size([],0).
list_size([_|T],Size):-
	list_size(T,Size1),
	Size is Size1 + 1.

% b)
list_sum([],0).
list_sum([H|T],Sum):-
	list_sum(T,Sum1),
	Sum is Sum1 + H.

% c)
list_prod([],1).
list_prod([H|T],Prod):-
	list_prod(T,Prod1),
	Prod is Prod1 * H.

% d)
inner_product([],[],0).
inner_product([H1|T1],[H2|T2],Result):-
	inner_product(T1,T2,Result1),
	Result is Result1 + (H1 * H2).

% e)
count(_,[],0).
count(Elem,[H|T],N):-
	Elem == H,
	count(Elem,T,N1),
	N is N1 + 1.
count(Elem,[H|T],N):-
	Elem \= H,
	count(Elem,T,N1),
	N is N1 + 0.
