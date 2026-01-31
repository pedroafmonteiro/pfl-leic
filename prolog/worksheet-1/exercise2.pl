% Teachers and Students

% a)

teaches(adalberto, algorithms).
teaches(bernardete, databases).
teaches(capitolino, compilers).
teaches(diogenes, statistics).
teaches(ermelinda, networks).

attends(alberto, algorithms).
attends(bruna, algorithms).
attends(cristina, algorithms).
attends(diogo, algorithms).
attends(eduarda, algorithms).

attends(antonio, databases).
attends(bruno, databases).
attends(cristina, databases).
attends(duarte, databases).
attends(eduardo, databases).

attends(alberto, compilers).
attends(bernardo, compilers).
attends(clara, compilers).
attends(diana, compilers).
attends(eurico, compilers).

attends(antonio, statistics).
attends(bruna, statistics).
attends(claudio, statistics).
attends(duarte, statistics).
attends(eva, statistics).

attends(alvaro, networks).
attends(beatriz, networks).
attends(claudio, networks).
attends(diana, networks).
attends(eduardo, networks).

% c)

% i.
student(X, Y):- attends(X, Z), teaches(Y,Z).
student(X):- student(X,_).
students:- student(_,_).

% ii.
% student(Student, Professor)

% iii.
teacher(Y, X) :- student(X, Y).

% iv.
studentOfBoth(S, X, Y) :- student(S, X), student(S, Y), X \= Y.

% v.
colleaguesStudents(X, Y) :- attends(X, Course), attends(Y, Course), X \= Y.

colleaguesTeachers(X, Y) :- teaches(X, _), teaches(Y, _), X \= Y.

colleagues(X, Y) :- colleaguesStudents(X, Y).
colleagues(X, Y) :- colleaguesTeachers(X, Y).

% vi.
attendsMultipleCourses(X) :- attends(X, C1), attends(X, C2), C1 \= C2.