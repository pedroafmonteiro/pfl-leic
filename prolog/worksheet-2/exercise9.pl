% Jobs and Supervisors Revisited

:- ensure_loaded('../worksheet-1/exercise5.pl').

superior(X,Y):-
	job(J1,X),
	job(J2,Y),
	supervised_by(J2,J1).