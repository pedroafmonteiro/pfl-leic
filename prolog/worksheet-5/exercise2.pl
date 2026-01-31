% Teachers and Students Reloaded

:- ensure_loaded('../worksheet-1/exercise2.pl').

% a)
teachers(T):-
	setof(Teacher,S^teacher(Teacher,S),T).

% c)
students_of(T,S):-
	findall(Student,teacher(T,Student),S).

% d)
teachers_of(S,T):-
	findall(Teacher,teacher(Teacher,S),T).

% e)
common_courses(S1,S2,C):-
	findall(Course,(attends(S1,Course),attends(S2,Course)),C).

% f)
more_than_one_course(L):-
	setof(Student,X^Y^(attends(Student,X),attends(Student,Y),X @< Y),L).

% g)
strangers(L):-
	findall(S1-S2,(student(S1),student(S2), \+ (attends(S1,C),attends(S2,C)),S1 \= S2,S1 @< S2),L).

% h)
good_groups(L):-
	findall(S1-S2,
		( student(S1), student(S2), S1 @< S2,
			setof(C, (attends(S1,C), attends(S2,C)), Cs),
			length(Cs, N), N > 1 ),
	L).