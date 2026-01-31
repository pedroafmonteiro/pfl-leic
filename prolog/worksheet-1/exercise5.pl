% Jobs and Bosses

job(technician, eleuterio).
job(technician, juvenaldo).
job(analyst, leonilde).
job(analyst, marciliano).
job(engineer, osvaldo).
job(engineer, porfirio).
job(engineer, reginaldo).
job(supervisor, sisnando).
job(chief_supervisor, gertrudes).
job(secretary, felismina).
job(director, asdrubal).

supervised_by(technician, engineer).
supervised_by(engineer, supervisor).
supervised_by(analyst, supervisor).
supervised_by(supervisor, chief_supervisor).
supervised_by(chief_supervisor, director).
supervised_by(secretary, director).

% a)

% i.
% Does sisnando hold the job position that directly supervises analysts?

% ii.
% What is the second-level supervisor of technicians?

% iii.
% Who are all the people that hold job positions directly supervised by supervisors?

% iv.
% Who are all the people that asdrubal directly supervises?

% b)

% i.
% yes

% ii.
% Y = supervisor

% iii.
/* 
J = analyst,
P = leonilde ? ;
J = analyst,
P = marciliano ? ;
J = engineer,
P = osvaldo ? ;
J = engineer,
P = porfirio ? ;
J = engineer,
P = reginaldo ? ;
no
*/

% iv.
/*
P = gertrudes ? ;
P = felismina ? ;
no
*/

% c)

% i.
directSupervisor(X, Y):- job(_S, X), supervised_by(_T,_S), job(_T,Y), X \= Y.

% ii.
sameSupervisor(X, Y):- job(_S1,X), job(_S2,Y), supervised_by(_S1,_J), supervised_by(_S2,_J), X \= Y.

% iii.
responsibleMoreThanOne(X):- job(_S,X), supervised_by(_T1,_S), supervised_by(_T2,_S), _T1 \= _T2.

% iv.
supervisorOfSupervisor(X, Y):- job(_S,X), supervised_by(_P,_S), supervised_by(_T,_P), job(_T,Y), X \= Y.