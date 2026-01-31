% Backtracking II, the Sequel

a(a1, 1).
a(A2, 2).
a(a3, N).

b(1, b1).
b(2, B2).
b(N, b3).

c(X, Y):- a(X, Z), b(Z, Y).
d(X, Y):- a(X, Z), b(Y, Z).
d(X, Y):- a(Z, X), b(Z, Y).

% c)

% i.
/*
Answers:
1. A = _ (uninstantiated varible)
2. A = a3

prolog will attempt to match a(A, 2) against the facts in a/2:
- a(a1, 1): fails, because the second argument 1 does not match 2.
- a(A2, 2): succeeds, because the second argument matches and
			the variable A unifies with the variable A2
			(A2 is just a placeholder, so A remains an unbound variable (often represented as _)).
- a(a3, N): succeeds, because the variable N unifies with 2 and
			the variable A unifies with a3.
*/

% ii.
/*
Answers:
1. A = 2
*/

% iii.
/*
Answers:
1. A = a1, Z = 1 and N = 1
2. A = _, Z = 2 and B2 = b3
3. A = _, Z = 2 and N = 2
4. A = a3, Z = 2 and B2 = b3
5. A = a3, Z = N
*/

% iv.
/*
1. A = a1, B = b1
2. A = a1, B = b3
3. A = _, B = _ (both variables)
4. A = _, B = b3 (A is var)
5. A = a3, B = b1
6. A = a3, B = _ (B is var)
7. A = a3, B = b3
*/

% v.
/*
1. A = a1, B = 2
2. A = _, B = 2
3. A = a3, B = 1
4. A = a3, B = 2
5. A = a3, B = _

6. A = 1, B = b3
7. A = 2, B = b1
8. A = 2, B = _
9. A = 2, B = b3
10. A = _, B = b3
*/