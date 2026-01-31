% Schedules

% class(Course, ClassType, DayOfWeek, Time, Duration)
class(pfl, t, '2 Tue', 15, 2).
class(pfl, tp, '2 Tue', 10.5, 2).
class(lbaw, t, '3 Wed', 10.5, 2).
class(lbaw, tp, '3 Wed', 8.5, 2).
class(ipc, t, '4 Thu', 14.5, 1.5).
class(ipc, tp, '4 Thu', 16, 1.5).
class(fsi, t, '1 Mon', 10.5, 2).
class(fsi, tp, '5 Fri', 8.5, 2).
class(rc, t, '5 Fri', 10.5, 2).
class(rc, tp, '1 Mon', 8.5, 2).

% a)
same_day(C1, C2) :-
	C1 \= C2,
	class(C1, _, D, _, _),
	class(C2, _, D, _, _).

% b)
daily_courses(D, C) :-
	setof(Course, Type^Time^Dur^class(Course, Type, D, Time, Dur), C).

% c)
short_classes(L):-
	findall(Course-Day/Time,(class(Course,_,Day,Time,Duration), Duration < 2),L).

% d)
course_classes(Course, Classes):-
	findall(Day/Time-Type,class(Course,Type,Day,Time,_),Classes).

% e)
courses(L):-
	setof(Course,Type^Day^Time^Duration^(class(Course,Type,Day,Time,Duration)),L).

% f)
schedule:-
	setof(Day/Time-Course/Type,Duration^(class(Course,Type,Day,Time,Duration)),Schedule),
	write(Schedule).

% g)
translate('1 Mon', 'Mon').
translate('2 Tue', 'Tue').
translate('3 Wed', 'Wed').
translate('4 Thu', 'Thu').
translate('5 Fri', 'Fri').

schedule2:-
	setof(Day/Time-Course/Type,Duration^(class(Course,Type,Day,Time,Duration)),Schedule),
	write(Schedule).

% h)
find_class:-
	write('Day: '), read(Day),
	write('Time: '), read(Time),
	(class(Course, Type, Day, StartTime, Duration), 
	    Time >= StartTime, 
	    Time < StartTime + Duration,
	    format('~w (~w) starts at ~w and lasts ~w hours~n', [Course, Type, StartTime, Duration])
	;   write('No class at that time~n')
	).
	