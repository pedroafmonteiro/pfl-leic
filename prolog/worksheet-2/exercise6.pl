% Greatest Common Divisor and Least Common Multiple

% a)
gcd(X,0,X).
gcd(X,Y,G):-
	X > 0,
	Y > 0,
	G1 is X mod Y,
	gcd(Y, G1, G).

lcm(X,Y,M):-
	X > 0,
	Y > 0,
	gcd(X,Y,G),
	M is (X * Y) // G.