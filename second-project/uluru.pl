:-use_module(library(lists)).

% Defines the available colors (birds) in the game.
colors([green, yellow, blue, orange, white, black]).

% Constraint: X can go into any of the positions on the board.
% This is a wildcard constraint that is always true.
anywhere(_,_).

% Constraint: X must be next to Y.
% If X and Y are the same, the constraint is trivially satisfied (cut !).
% Otherwise, checks if X follows Y or Y follows X in the Board list.
next_to(X,X,_):- !.
next_to(X,Y,Board):-
	append(_,[X,Y|_],Board);
	append(_,[Y,X|_],Board).

% Constraint: X must be exactly one space apart from Y (e.g. [X, Z, Y]).
% If X and Y are the same, satisfied.
% Otherwise, checks if there is exactly one element between X and Y.
one_space(X,X,_):- !.
one_space(X,Y,Board):-
	append(_,[X,_,Y|_],Board);
	append(_,[Y,_,X|_],Board).

% Constraint: X must be across from Y.
% Defines specific index mappings for "across": 
% Positions {1,2} are across from {4,5,6}.
% Note: Index 3 is not included in these groups.
across(X,X,_):- !.
across(X,Y,Board):-
	element_index(X,Board,Ix),
	element_index(Y,Board,Iy),
	((member(Ix,[1,2]), member(Iy,[4,5,6]));
	(member(Ix,[4,5,6]), member(Iy,[1,2]))).

% Constraint: X and Y must be on the same edge.
% Defines two edge groups: positions {1,2} and positions {4,5,6}.
% Checks if both X and Y fall into the same group.
same_edge(X,X,_):- !.
same_edge(X,Y,Board):-
	element_index(X,Board,Ix),
	element_index(Y,Board,Iy),
	((member(Ix,[1,2]), member(Iy,[1,2]));
	(member(Ix,[4,5,6]), member(Iy,[4,5,6]))).

% Constraint: X must be in one of the positions given in the list L.
% Finds the index of X and checks if it is a member of L.
position(X,L,Board):-
	element_index(X,Board,Ix),
	member(Ix,L).

% Helper predicate: Returns the 1-based Index of Element in the list.
element_index(Element, [Element|_], 1).
element_index(Element, [_|Tail], Index):-
	element_index(Element,Tail,SubIndex),
	Index is SubIndex + 1.

% Part 1
% Attempts to find a Board permutation that satisfies all Constraints.
solve(Constraints,Board):-
	colors(Colors),
	permutation(Colors,Board),
	check_constraints(Constraints,Board).

% Helper: Iterates through the list of constraints and ensures each one holds for the Board.
% call(Constraint, Board) executes the constraint predicate (e.g., next_to(white, orange, Board)).
check_constraints([], _).
check_constraints([Constraint | Rest], Board):-
    call(Constraint,Board),
    check_constraints(Rest, Board).

% Part 2
% Calculates the best possible score achievable given the constraints.
% Score = 0 means all constraints satisfied.
% Score < 0 means some constraints failed (each failure is -1).
best_score(Constraints, Score):-
	colors(Colors),
	% Collect scores for ALL permutations
	findall(CurrentScore,(
		permutation(Colors,Board),
		score(Constraints, Board, CurrentScore)
	),AllScores),
	% Sort to find the highest score (last element of sorted list)
	sort(AllScores,Sub),
	last(Sub,Score).

% Calculates score for a specific Board configuration.
% Base case: No constraints left, score is 0.
score([], _, 0).
% Case 1: Constraint is satisfied. No penalty. 
% We use cut (!) to prevent backtracking into the failure case for this constraint.
score([Constraint | Rest], Board, Score):-
	call(Constraint, Board), !,
	score(Rest,Board,Score).
% Case 2: Constraint failed. Score is reduced by 1.
score([_ | Rest], Board, Score):-
	score(Rest,Board,Score1),
	Score is Score1 - 1.

% Examples
%% 12 solutions
example(1, [ next_to(white,orange),
	next_to(black,black),
	across(yellow,orange),
	next_to(green,yellow),
	position(blue,[1,2,6]),
	across(yellow,blue) ]).
%% 1 solution
example(2, [ across(white,yellow),
	position(black,[1,4]),
	position(yellow,[1,5]),
	next_to(green, blue),
	same_edge(blue,yellow),
	one_space(orange,black) ]).
%% no solutions (5 constraints are satisfiable)
example(3, [ across(white,yellow),
	position(black,[1,4]),
	position(yellow,[1,5]),
	same_edge(green, black),
	same_edge(blue,yellow),
	one_space(orange,black) ]).
%% same as above, different order of constraints
example(4, [ position(yellow,[1,5]),
	one_space(orange,black),
	same_edge(green, black),
	same_edge(blue,yellow),
	position(black,[1,4]),
	across(white,yellow) ]).

/*

% Calculates the sum of integers from 0 to N recursively.
% Base case: sum of 0 is 0.
sum_rec(0,0).
% Recursive step: Sum(N) = Sum(N-1) + N.
sum_rec(N,Sum):-
    N > 0,
    N1 is N-1,
    sum_rec(N1,Sum1),
    Sum is Sum1 + N.

% Checks if a number X is prime.
% is_prime(+X)
% 2 is the smallest prime.
is_prime(2).
% For X > 2, X must be odd, and not divisible by any number from X-1 down to 2.
is_prime(X) :-
	X > 2,
	X mod 2 =\= 0,
	check_prime(X, X - 1).

% Helper: Checks if X is divisible by D.
% Base case: If D reaches 1, no divisors were found -> X is prime.
check_prime(_, 1).
% Recursive step: If X is not divisible by D, check D-1.
check_prime(X, D) :-
	D > 1,
	X mod D =\= 0,
	D1 is D - 1,
	check_prime(X, D1).

% Tail recursive version of sum_rec.
% Uses an accumulator to store the partial sum.
sum_rec(N, Sum):- sum_rec(N,Sum,0).
% Base case: when N is 0, the accumulator holds the final result.
sum_rec(0,Sum,Sum).
% Recursive step: Add N to Acc, decrement N, and recurse.
sum_rec(N,Sum,Acc):-
	N > 0,
	N1 is N-1,
	Acc1 is Acc + N,
	sum_rec(N1,Sum,Acc1).

% Reverses a list.
% Uses an accumulator to build the reversed list in O(N).
invert(L,R):-
	invert_acc(L, [], R).

% Base case: Input list is empty, result is the accumulator.
invert_acc([], Acc, Acc).
% Recursive step: Move Head to the front of Accumulator.
invert_acc([H|T], Acc, R):-
	invert_acc(T, [H|Acc], R).

% Intersperses an element between elements of a list.
% Base case: Empty list -> Empty list.
intersperse(_, [], []).
% Base case: Single element -> Single element (no separator added).
intersperse(_, [X], [X]).
% Recursive step: Add Head, then Element, then recurse on Tail.
% Ensure Tail is not empty to avoid trailing separator.
intersperse(Elem, [H|T], [H,Elem|R]) :-
	T \= [],
	intersperse(Elem, T, R).

% a) Implement list_append(?L1, ?L2, ?L3), where L3 is the concatenation of lists L1 and L2.
% Base case: Appending to an empty list gives the second list.
list_append([], L2, L2).
% Recursive step: Keep head X, append tail Xs to L2.
list_append([X | Xs], L2, [X | L3]) :- list_append(Xs, L2, L3).

% b) Implement list_member(?Elem, ?List), which verifies if Elem is a member of List, using solely the append predicate exactly once.
% Concept: Elem is in List if List can be split into some Prefix and a Suffix starting with Elem.
list_member(Elem, List) :- append(_, [Elem | _], List).

% c) Implement list_last(+List, ?Last), which unifies Last with the last element of List, using solely the append predicate exactly once.
% Concept: Last is the last element if List is some Prefix followed by a list containing only [Last].
list_last(List, Last) :- append(_, [Last], List).

% d) Implement list_nth(?N, ?List, ?Elem), which unifies Elem with the Nth element of List, using only the append and length predicates.
% Concept: Elem is at index N (0-based) if there is a Prefix of length N before it.
list_nth(N, List, Elem) :- append(Prefix, [Elem | _], List), length(Prefix, N).

% e) Implement list_append(+ListOfLists, ?List), which appends a list of lists.
% Base case: Empty list of lists result in empty list.
list_append([], []).
% Case: Head is empty list, skip it.
list_append([[] | ListOfLists], List) :- list_append(ListOfLists, List).
% Case: Head is non-empty [X|Xs]. Add X to result, keep Xs in the 'queue' (by putting it back or processing).
% Here: Takes X, and recursively appends [Xs | Rest].
list_append([[X | Xs] | ListOfLists], [X | List]) :- list_append([Xs | ListOfLists], List).

% f) Implement list_del(+List, +Elem, ?Res), which eliminates an occurrence of Elem from List, unifying the result with Res, using only the append predicate twice.
% Concept: Split List into Prefix and [Elem|Suffix]. Then join Prefix and Suffix.
list_del(List, Elem, Res) :- append(Prefix, [Elem | Suffix], List), append(Prefix, Suffix, Res).

% g) Implement list_before(?First, ?Second, ?List), which succeeds if the first two arguments are members of List, and First occurs before Second, using only the append predicate twice.
% Concept: Split List at First to get Suffix. Then check if Second is in Suffix.
list_before(First, Second, List) :- append(_, [First | Suffix], List), append(_, [Second | _], Suffix).

% h) Implement list_replace_one(+X, +Y, +List1, ?List2), which replaces one occurrence of X in List1 by Y, resulting in List2, using only the append predicate twice.
% Concept: Split List1 into Prefix and [X|Suffix]. Recombine Prefix and [Y|Suffix].
list_replace_one(X, Y, List1, List2) :- append(Prefix, [X | Suffix], List1), append(Prefix, [Y | Suffix], List2).

% i) Implement list_repeated(+X, +List), which succeeds if X occurs repeatedly (at least twice) in List, using only the append predicate twice.
% Concept: Find X in List, getting Suffix. Then find X again in Suffix.
list_repeated(X, List) :- append(_, [X | Suffix], List), append(_, [X | _], Suffix).

% j) Implement list_slice(+List1, +Index, +Size, ?List2), which extracts a slide of size Size from List1 starting at index Index, resulting in List2, using only the append and length predicates.
% Concept: 
% 1. Split List into Prefix (len Index) and Suffix (Rest).
% 2. Split Suffix into List2 (len Size) and _ (Remainder).
list_slice(List, Index, Size, List2) :- append(Prefix, Suffix, List), length(Prefix, Index), append(List2, _, Suffix), length(List2, Size).

% k) Implement list_shift_rotate(+List1, +N, ?List2), which rotates List1 by N elements to the left, resulting in List2, using only the append and length predicates.
% Concept:
% 1. Split List1 into Prefix (len N) and Suffix.
% 2. List2 is Suffix followed by Prefix.
list_shift_rotate(List1, N, List2) :- length(Prefix, N), append(Prefix, Suffix, List1), append(Suffix, Prefix, List2).

% Prints Text T wrapped in Separator S and Padding P spaces.
% Note: print_n is assumed to be defined elsewhere or built-in (not present here).
print_text(T,S,P):-
	write(S),
	print_n(P,' '),
	print_string(T),
	print_n(P,' '),
	write(S).

% Prints a list of character codes as a string.
print_string([]).
print_string([H|T]):-
	put_code(H),
	print_string(T).

% Graph Problems (Flights)
% Data usually of form: flight(Origin, Dest, Company, Code, Hour, Duration).

% a) Get all unique nodes (cities) in the flight network.
% Uses setof to collect all Origins and all Destinations, appends them, and sorts to remove duplicates.
get_all_nodes(L):-
    setof(O, D^C^CO^H^DU^flight(O, D, C, CO, H, DU), Origins),
    setof(D, O^C^CO^H^DU^flight(O, D, C, CO, H, DU), Destinations),
    append(Origins, Destinations, AllNodes),
    sort(AllNodes, L).

% b) Get all cities served by a specific Company.
% Checks both incoming and outgoing flights for the company.
cities_by_company(Comp,Cities):-
	setof(C,D^Code^Hr^Dur^(
		flight(C,D,Comp,Code,Hr,Dur);
		flight(D,C,Comp,Code,Hr,Dur)
	),Cities).

% Finds the company that serves the most diverse set of cities (highest count).
most_diversified(C):-
	% 1. Collect Count-Company pairs for all companies.
    setof(Count-Company,Cities^(cities_by_company(Company,Cities),length(Cities,Count)),CList),
    % 2. Find the Maximum Count.
    setof(Company1,(member(Count1-Company1,CList), \+ (member(Count2-_,CList), Count2 > Count1)),Maxs),
    % 3. Return a member of the top list (in case of ties).
    member(C,Maxs).

% c) Depth First Search (DFS) to find path.
% Base case: Current is Destination. Path is empty (no more flights needed).
dfs_aux(A,A,_,[]).
% Recursive step: Find a flight to Next, avoid Cycles, append Code to Path.
dfs_aux(Current,Destination,Visited,[Code|T]):-
    flight(Current,Next,_,Code,_,_),
    \+ member(Next,Visited),
    dfs_aux(Next,Destination,[Next|Visited],T).

% Find all paths (setof removes duplicates and sorts).
find_flights(Origin,Destination,Flights):-
    setof(Path,dfs_aux(Origin,Destination,[Origin],Path),Flights).

% d) Breadth First Search (BFS) to find path.
% Note: Invert is logically redundant if maintained globally, but kept for self-containment.
invert(L,R):-
	invert_acc(L, [], R).

invert_acc([], Acc, Acc).
invert_acc([H|T], Acc, R):-
	invert_acc(T, [H|Acc], R).

% BFS Worker
% Structure of Queue Element: (CurrentNode, CurrentPathCodes, VisitedNodes)
% Base Case: Head of queue is Destination. Return the Path found so far.
bfs_aux([(Destination,Path,_)|_],Destination,Path).
% Case: Head is Destination, but we skip it to find other paths in the Queue.
bfs_aux([(Destination, _, _)|Rest], Destination, FinalPath):-
    bfs_aux(Rest, Destination, FinalPath).
% Recursive step: Expand Current Node.
bfs_aux([(Current, Path, Visited)|Rest], Destination, FinalPath):-
    Current \= Destination,
    % Find all valid children from Current
    findall(
        (Next, [Code|Path], [Next|Visited]),
        (
            flight(Current, Next, _, Code, _, _),
            \+ member(Next, Visited)
        ),
        Children
    ),
    % Append Children to End of Queue (FIFO for BFS)
    append(Rest, Children, NewQueue),
    bfs_aux(NewQueue, Destination, FinalPath).

% Wrapper for BFS.
% Starts with Queue containing [(Origin, [], [Origin])].
find_flights_bfs(Origin,Destination,Flights):-
    findall(FinalPath,(
        bfs_aux([(Origin, [], [Origin])],Destination,Path),
        invert(Path, FinalPath) % BFS builds path in reverse
    ),Flights).

% e) Find all flights using DFS (findall keeps duplicates if any).
find_all_flights(Origin, Destination, Flights):-
    findall(Path, dfs_aux(Origin, Destination, [Origin], Path), Flights).

% f) Find flight paths with the minimum number of stops.
% Method:
% 1. Get all paths using BFS (bfs is good for shortest path in unweighted graphs).
% 2. Filter for paths that have the minimal length found in the set.
find_flights_least_stops(Origin,Destination,Flights):-
    find_flights_bfs(Origin,Destination,SubList),
    findall(F1,(member(F1,SubList), length(F1,Count1), \+ (member(F2,SubList), length(F2,Count2), Count2 < Count1)),Flights).

% g) Find flights that visit a specific set of required stops.
% Method: Get all flights, then filter those that visit all 'Stops'.
find_flights_stops(Origin,Destination,Stops,Flights):-
    find_all_flights(Origin, Destination, AllPaths),
    findall(Path, 
        (member(Path, AllPaths),
         visits_all_stops(Path, Stops)),
        Flights).

% Helper: Checks if Path visits everything in Stops.
visits_all_stops(Path, Stops):-
    get_visited_cities(Path, Cities),
    all_members(Stops, Cities).

% Helper: Converts list of flight codes (Path) to list of Cities visited.
get_visited_cities(Codes, Cities):-
    findall(City, 
        (member(Code, Codes), 
         (flight(City, _, _, Code, _, _); flight(_, City, _, Code, _, _))),
        AllCities),
    sort(AllCities, Cities).

% Helper: Checks subset relationship.
all_members([], _).
all_members([H|T], List):-
    member(H, List),
    all_members(T, List).

% h) Find circular trips (round trips) starting/ending at Origin, max length MaxSize.
% A cycle must be at least length 1.
find_circular_trip(MaxSize, Origin, Cycle):-
    dfs_circular(Origin, Origin, [Origin], [], MaxSize, Cycle),
    length(Cycle, Len),
    Len > 0.

% Base case for circular dfs:
% Current is one step away from Destination (Origin), and length is within limit.
% Note: Constraints check if we can close the loop.
dfs_circular(Current, Destination, Visited, Path, MaxSize, Path):-
    Current \= Destination,
    flight(Current, Destination, _, Code, _, _),
    length(Path, Len),
    Len < MaxSize.
% Recursive step:
% Move to Next node, ensuring it's not visited (except we want to revisit Origin at the very end, handled by base case).
dfs_circular(Current, Destination, Visited, Path, MaxSize, FinalPath):-
    flight(Current, Next, _, Code, _, _),
    \+ member(Next, Visited),
    length(Path, Len),
    Len < MaxSize,
    dfs_circular(Next, Destination, [Next|Visited], [Code|Path], MaxSize, FinalPath).

% i) Find all circular trips.
find_circular_trips(MaxSize, Origin, Cycles):-
    findall(Cycle, find_circular_trip(MaxSize, Origin, Cycle), Cycles).

% j) Checks if a list of nodes is Strongly Connected (every node reaches every other node).
strongly_connected(ListOfNodes):-
    ListOfNodes \= [],
    % Double negation: There is NO pair (A,B) such that A cannot reach B.
    \+ (member(A, ListOfNodes), member(B, ListOfNodes), A \= B, \+ can_reach(A, B, ListOfNodes)).

% Helper: Reachability check using DFS restricted to AllowedNodes.
can_reach(A, B, AllowedNodes):-
    can_reach_aux(A, B, AllowedNodes, [A]).

can_reach_aux(A, A, _, _).
can_reach_aux(Current, Destination, AllowedNodes, Visited):-
    flight(Current, Next, _, _, _, _),
    member(Next, AllowedNodes),
    \+ member(Next, Visited),
    can_reach_aux(Next, Destination, AllowedNodes, [Next|Visited]).

% k) Find Strongly Connected Components (max subgraphs that are strongly connected).
strongly_connected_components(Components):-
    get_all_nodes(AllNodes),
    findall(Component, 
        (subset(AllNodes, Component), 
         Component \= [],
         strongly_connected(Component),
         % Ensure maximality: No larger subset containing this one is strongly connected.
         \+ (subset(AllNodes, Larger), 
             Larger \= Component,
             strictly_contains(Larger, Component),
             strongly_connected(Larger))),
        Components).

subset([], []).
subset([H|T], [H|R]):- subset(T, R).
subset([_|T], R):- subset(T, R).

strictly_contains(L1, L2):-
    % all elements of L2 are in L1 (L2 is subset of L1)
    \+ (member(X, L2), \+ member(X, L1)),
    % and there is an element in L1 not in L2
    member(Y, L1),
    \+ member(Y, L2).

% l) Find Bridges (flights that, if removed, disconnect the graph or a cycle).
% Definition here: A flight is a bridge if it is NOT part of any cycle.
bridges(ListOfBridges):-
    findall(Code, is_bridge(Code), ListOfBridges).

is_bridge(Code):-
    flight(Origin, Destination, _, Code, _, _),
    % It is a bridge if we CANNOT find a path from Origin to Destination EXCLUDING this flight.
    \+ in_cycle(Origin, Destination, Code).

% Checks if there is alternative path.
in_cycle(Origin, Destination, ExcludeCode):-
    dfs_exclude(Origin, Destination, [Origin], ExcludeCode).

dfs_exclude(A, A, _, _).
dfs_exclude(Current, Destination, Visited, ExcludeCode):-
    flight(Current, Next, _, Code, _, _),
    Code \= ExcludeCode,
    \+ member(Next, Visited),
    dfs_exclude(Next, Destination, [Next|Visited], ExcludeCode).



integer(A)      A is an integer
float(A)        A is a floating point number
number(A)       A is a number (integer or float)
atom(A)         A is an atom
atomic(A)       A is an atom or a number
compound(A)     A is a compound term
var(A)          A is a variable (it is not instantiated)
nonvar(A)       A is an atom, a number or a compound term
ground(A)       A is nonvar, and all substructures are nonvar

op(+Precedence, +Type, +Name).
Precedence is a number between 1 and 1200
Type defines the type and associativity of the operator.
	Prefix - fx or fy           f defines the position of the operator
	Postfix - xf or yf          x and y represent the operands
	Infix - xfx, xfy or yfx     x means non-associative and y means side-associate

	:- op(1200, xfx, [ :-, --> ]).
	:- op(1200, fx, [:-, ?- ]).
	:- op(1150, fx, [mode, public, dynamic, volatile, discontiguous, multifile, block, meta_predicate, initialization]).
	:- op(1100, xfy, [;, do]).
	:- op(1050, xfy, [ -> ]).
	:- op(1000, xfy, [ ',' ]).
	:- op(900, fy, [\+, spy, nospy]).
	:- op(700, xfx, [=, \=, is, =.., ==, \==, @<, @>, @=<, @>=, =:=, =\=, <, >, =<, >=]).
	:- op(550, xfy, [:]).
	:- op(500, yfx, [+, -, \, /\, \/]).
	:- op(400, yfx, [*, /, //, div, mod, rem, <.<, >>]). (no point betwen <)
	:- op(200, xfx, [**]).
	:- op(200, xfy, [ ^ ]).
	:- op(200, fy, [+, -, \]).
*/