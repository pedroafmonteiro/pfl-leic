% Backtracking and Search Tree

d(2).
d(4).

q(4).
q(16).

u(1).

pairs(X, Y):- d(X), q(Y).
pairs(X, X):- u(X).

% a)
/*
X = 2, Y = 4
X = 2, Y = 16
X = 4, Y = 4
X = 4, Y = 16
X = 1, Y = 1
*/