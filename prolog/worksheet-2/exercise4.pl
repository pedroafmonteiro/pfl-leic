% Recursion

% a)
factorial(0,1).
factorial(N,F):-
    N > 0,
    N1 is N-1,
    factorial(N1,F1),
    F is F1 * N.

% b)
sum_rec(0,0).
sum_rec(N,Sum):-
    N > 0,
    N1 is N-1,
    sum_rec(N1,Sum1),
    Sum is Sum1 + N.

% c)
pow_rec(_,0,1).
pow_rec(X,Y,P):-
    X > 0,
    Y > 0,
    Y1 is Y-1,
    pow_rec(X,Y1,P1),
    P is P1 * X.

% d)
square_rec(0,0).
square_rec(N,S):-
    N > 0,
    N1 is N-1,
    square_rec(N1,S1),
    S is S1 + N + N - 1.

% e)
fibonacci(0,0).
fibonacci(1,1).
fibonacci(N,F):-
    N > 1,
    N1 is N-1,
    N2 is N-2,
    fibonacci(N1,F1),
    fibonacci(N2,F2),
    F is F1 + F2.

% f)
collatz(1,0).
collatz(N,S):-
    N > 1,
    0 =:= N mod 2,
    N1 is (N div 2),
    collatz(N1,S1),
    S is S1 + 1.
collatz(N,S):-
    N > 1,
    1 =:= N mod 2,
    N1 is (3 * N + 1),
    collatz(N1,S1),
    S is S1 + 1.

% g)
has_divisor(N, X) :-
    X * X =< N,
    (0 is N mod X ; (X1 is X + 1, has_divisor(N, X1))).

is_prime(1).
is_prime(2).
is_prime(X):-
    X > 2,
    \+ has_divisor(X,2).
