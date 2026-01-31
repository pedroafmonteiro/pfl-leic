% Lists of Numbers

% a)
list_to(N,R):-
	N >= 1,
	list_from_to(1,N,R).
list_to(N, []) :- N < 1.

:- use_module(library(lists)).

% b)
list_from_to(Inf, Sup, List) :-
	list_from_to_step(Inf, Sup, 1, List).

% c)
list_from_to_step(Inf, Sup, Step, List) :-
	Step0 is abs(Step),
	Step0 =\= 0,
	Inf =< Sup,
	Step1 = Step0,
	list_from_to_step_inc(Inf, Sup, Step1, List).
list_from_to_step(Inf, Sup, Step, List) :-
	Step0 is abs(Step),
	Step0 =\= 0,
	Inf > Sup,
	Step1 is -Step0,
	list_from_to_step_inc(Inf, Sup, Step1, List).

list_from_to_step_inc(Cur, Sup, Step, [Cur|Rest]) :-
	Step > 0,
	Cur =< Sup,
	Next is Cur + Step,
	list_from_to_step_inc(Next, Sup, Step, Rest).
list_from_to_step_inc(Cur, Sup, Step, [Cur|Rest]) :-
	Step < 0,
	Cur >= Sup,
	Next is Cur + Step,
	list_from_to_step_inc(Next, Sup, Step, Rest).
list_from_to_step_inc(Cur, Sup, Step, []) :-
	Step > 0,
	Cur > Sup.
list_from_to_step_inc(Cur, Sup, Step, []) :-
	Step < 0,
	Cur < Sup.

% e)
primes(N, List) :-
	N >= 2,
	list_from_to(2, N, Cands),
	include(is_prime, Cands, List).
primes(N, []) :- N < 2.

is_prime(2).
is_prime(N) :-
	integer(N), N > 2,
	N mod 2 =\= 0,
	\+ has_factor(N, 3).

has_factor(N, F) :-
	F * F =< N,
	N mod F =:= 0.
has_factor(N, F) :-
	F * F =< N,
	F2 is F + 2,
	has_factor(N, F2).

% f)
fibs(N, List) :-
	N >= 0,
	list_from_to(0, N, Idx),
	maplist(fib, Idx, List).
fibs(N, []) :- N < 0.

fib(0, 0).
fib(1, 1).
fib(N, F) :-
	N > 1,
	fib_iter(2, N, 0, 1, F).

fib_iter(I, N, A, B, F) :-
	I > N,
	F = B.
fib_iter(I, N, A, B, F) :-
	I =< N,
	Next is A + B,
	I1 is I + 1,
	fib_iter(I1, N, B, Next, F).