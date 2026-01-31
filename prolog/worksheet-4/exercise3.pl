% Red and Green Cuts

immature(X):- adult(X), !, fail. % red
immature(_X).
adult(X):- person(X), !, age(X, N), N >=18. % red
adult(X):- turtle(X), !, age(X, N), N >=50. % red
adult(X):- spider(X), !, age(X, N), N>=1. % red
adult(X):- bat(X), !, age(X, N), N >=5. % red


