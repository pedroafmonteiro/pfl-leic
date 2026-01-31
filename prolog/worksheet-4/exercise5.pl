% Data Input and Output

% a)
print_n(0,_).
print_n(N,S):-
	N1 is N - 1,
	write(S),
	print_n(N1,S).

% b)
print_text(T,S,P):-
	write(S),
	print_n(P,' '),
	print_string(T),
	print_n(P,' '),
	write(S).

print_string([]).
print_string([H|T]):-
	put_code(H),
	print_string(T).

% c)
print_banner(T,S,P):-
	print_border(T,S,P),
	nl,
	print_text(T,S,P),
	nl,
	print_border(T,S,P).

print_border(T,S,P):-
	write(S),
	print_n(P,S),
	length(T,L),
	print_n(L,S),
	write(S),
	print_n(P,S).

% d)
read_number(X):-
	read_digits(0, X).

read_digits(Acc, X):-
	peek_code(C),
	process_digit(C, Acc, X).

process_digit(10, Acc, Acc).

process_digit(C, Acc, X):-
	C >= 48,
	C =< 57,
	get_code(C),
	Digit is C - 48,
	NewAcc is Acc * 10 + Digit,
	read_digits(NewAcc, X).

process_digit(C, Acc, Acc):-
	C \= 10,
	C < 48.

process_digit(C, Acc, Acc):-
	C \= 10,
	C > 57.

% e)
read_until_between(Min, Max, Value):-
	repeat,
	write('Insert a number between '),
	write(Min),
	write(' and '),
	write(Max),
	write(': '),
	read_number(Value),
	Value >= Min,
	Value =< Max,
	!.

% f)
read_string(X):-
	read_chars([], Rev),
	reverse_list(Rev, X).

read_chars(Acc, X):-
	get_code(C),
	process_char(C, Acc, X).

process_char(10, Acc, Acc).

process_char(C, Acc, X):-
	C \= 10,
	read_chars([C|Acc], X).

reverse_list(L, R) :- rev_acc(L, [], R).
rev_acc([], Acc, Acc).
rev_acc([H|T], Acc, R) :- rev_acc(T, [H|Acc], R).

