% Prolog and Backtracking

r(a, b).
r(a, d).
r(b, a).
r(a, c).

s(b, c).
s(b, d).
s(c, c).
s(d, e).

% a)

% i.
/*
X = a,
Y = b,
Z = c ? ;
X = a,
Y = b,
Z = d ? ;
X = a,
Y = d,
Z = e ? ;
X = a,
Y = c,
Z = c ? ;
no
*/

% ii.
/*
Y = c,
X = a ? ;
no
*/

% iii.
/*
X = a,
Y = c ? ;
no
*/

% b)

% i. 0
% ii. 0
% iii. 3
