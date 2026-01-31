% Family Relations

% a)

% Male Relations 
male(frank).
male(jay).
male(javier).
male(merle).

male(phil).
male(mitchell).
male(joe).
male(manny).
male(cameron).
male(bo).

male(dylan).
male(luke).
male(rexford).
male(calhoun).

male(george).

% Female Relations
female(grace).
female(dede).
female(gloria).
female(barb).

female(claire).
female(pameron).

female(haley).
female(alex).
female(lily).

female(poppy).

% Parent Relations
parent(grace, phil).
parent(frank, phil).

parent(dede, claire).
parent(jay, claire).
parent(dede, mitchell).
parent(jay, mitchell).

parent(jay, joe).
parent(gloria, joe).

parent(gloria, manny).
parent(javier, manny).

parent(barb, cameron).
parent(merle, cameron).
parent(barb, pameron).
parent(merle, pameron).

parent(phil, haley).
parent(claire, haley).
parent(phil, alex).
parent(claire, alex).
parent(phil, luke).
parent(claire, luke).

parent(mitchell, lily).
parent(cameron, lily).
parent(mitchell, rexford).
parent(cameron, rexford).

parent(pameron, calhoun).
parent(bo, calhoun).

parent(dylan, george).
parent(haley, george).
parent(dylan, poppy).
parent(haley, poppy).

% c)

father(X, Y):- parent(X,Y), male(X).
father(X):- father(X,_).
fathers:- father(_,_).

mother(X, Y):- parent(X,Y), female(X).
mother(X):- mother(X,_).
mothers:- mother(_,_).

grandfather(X, Y):- father(X,Z), parent(Z,Y).
grandfather(X):- grandfather(X,_).
grandfathers:- grandfather(_,_).

grandmother(X, Y):- mother(X,Z), parent(Z,Y).
grandmother(X):- grandmother(X,_).
grandmothers:- grandmother(_,_).

siblings(X, Y):- 
    parent(P1,X), parent(P1,Y),
    parent(P2,X), parent(P2,Y),
    P1 \= P2,
    X \= Y.
siblings(X):- siblings(X,_).
siblings:- siblings(_,_).

halfSiblings(X, Y):-
    parent(P,X), parent(P,Y), X \= Y,
    \+ siblings(X, Y).
halfSiblings(X):- halfSiblings(X,_).
halfSiblings:- halfSiblings(_,_).

cousins(X, Y):- (parent(P1,X), parent(P2,Y), siblings(P1, P2)), X \= Y.
cousins(X):- cousins(X,_).
cousins:- cousins(_,_).

uncle(X, Y):- male(X), parent(P,Y), siblings(X, P).
uncle(X):- uncle(X,_).
uncles:- uncle(_,_).

aunt(X, Y):- female(X), parent(P,Y), siblings(X, P).
aunt(X):- aunt(X,_).
aunts:- aunt(_,_).

% e)

marriage(jay, gloria, 2008, present).
marriage(jay, dede, 1968, 2003).