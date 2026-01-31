% Tail Recursion

% a)

factorial(N,F):- factorial(N,F,1).
factorial(0,F,F).
factorial(N,F,Acc):-
	N > 0,
	N1 is N-1,
	Acc1 is Acc * N,
	factorial(N1,F,Acc1).

sum_rec(N, Sum):- sum_rec(N,Sum,0).
sum_rec(0,Sum,Sum).
sum_rec(N,Sum,Acc):-
	N > 0,
	N1 is N-1,
	Acc1 is Acc + N,
	sum_rec(N1,Sum,Acc1).

pow_rec(X,Y,P):- pow_rec(X,Y,P,1).
pow_rec(_,0,P,P).
pow_rec(X,Y,P,Acc):-
	X > 0,
	Y > 0,
	Y1 is Y-1,
	Acc1 is Acc * X,
	pow_rec(X,Y1,P,Acc1).

square_rec(N,S):- square_rec(N,S,0).
square_rec(0,S,S).
square_rec(N,S,Acc):-
	N > 0,
	N1 is N-1,
	Acc1 is Acc + N + N -1,
	square_rec(N1,S,Acc1).

fibonacci(N,F):- fibonacci(N,0,1,F).
fibonacci(0,A,_,A).
fibonacci(N,A,B,F):-
	N > 0,
	N1 is N-1,
	C is A + B,
	fibonacci(N1,B,C,F).