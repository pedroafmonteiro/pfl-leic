% Flights

% flight(origin, destination, company, code, hour, duration)

flight(porto, lisbon, tap, tp1949, 1615, 60).
flight(lisbon, madrid, tap, tp1018, 1805, 75).
flight(lisbon, paris, tap, tp440, 1810, 150).
flight(lisbon, london, tap, tp1366, 1955, 165).
flight(london, lisbon, tap, tp1361, 1630, 160).
flight(porto, madrid, iberia, ib3095, 1640, 80).
flight(madrid, porto, iberia, ib3094, 1545, 80).
flight(madrid, lisbon, iberia, ib3106, 1945, 80).
flight(madrid, paris, iberia, ib3444, 1640, 125).
flight(madrid, london, iberia, ib3166, 1550, 145).
flight(london, madrid, iberia, ib3163, 1030, 140).
flight(porto, frankfurt, lufthansa, lh1177, 1230, 165).

% a)
get_all_nodes(L):-
    setof(O, D^C^CO^H^DU^flight(O, D, C, CO, H, DU), Origins),
    setof(D, O^C^CO^H^DU^flight(O, D, C, CO, H, DU), Destinations),
    append(Origins, Destinations, AllNodes),
    sort(AllNodes, L).

% b)
cities_by_company(Comp,Cities):-
	setof(C,D^Code^Hr^Dur^(
		flight(C,D,Comp,Code,Hr,Dur);
		flight(D,C,Comp,Code,Hr,Dur)
	),Cities).

most_diversified(C):-
    setof(Count-Company,Cities^(cities_by_company(Company,Cities),length(Cities,Count)),CList),
    setof(Company1,(member(Count1-Company1,CList), \+ (member(Count2-_,CList), Count2 > Count1)),Maxs),
    member(C,Maxs).

% c)
dfs_aux(A,A,_,[]).
dfs_aux(Current,Destination,Visited,[Code|T]):-
    flight(Current,Next,_,Code,_,_),
    \+ member(Next,Visited),
    dfs_aux(Next,Destination,[Next|Visited],T).

find_flights(Origin,Destination,Flights):-
    setof(Path,dfs_aux(Origin,Destination,[Origin],Path),Flights).

% d)
invert(L,R):-
	invert_acc(L, [], R).

invert_acc([], Acc, Acc).
invert_acc([H|T], Acc, R):-
	invert_acc(T, [H|Acc], R).

bfs_aux([(Destination,Path,_)|_],Destination,Path).
bfs_aux([(Destination, _, _)|Rest], Destination, FinalPath):-
    bfs_aux(Rest, Destination, FinalPath).
bfs_aux([(Current, Path, Visited)|Rest], Destination, FinalPath):-
    Current \= Destination,
    findall(
        (Next, [Code|Path], [Next|Visited]),
        (
            flight(Current, Next, _, Code, _, _),
            \+ member(Next, Visited)
        ),
        Children
    ),
    append(Rest, Children, NewQueue),
    bfs_aux(NewQueue, Destination, FinalPath).

find_flights_bfs(Origin,Destination,Flights):-
    findall(FinalPath,(
        bfs_aux([(Origin, [], [Origin])],Destination,Path),
        invert(Path, FinalPath)
    ),Flights).

% e)
find_all_flights(Origin, Destination, Flights):-
    findall(Path, dfs_aux(Origin, Destination, [Origin], Path), Flights).

% f)
find_flights_least_stops(Origin,Destination,Flights):-
    find_flights_bfs(Origin,Destination,SubList),
    findall(F1,(member(F1,SubList), length(F1,Count1), \+ (member(F2,SubList), length(F2,Count2), Count2 < Count1)),Flights).

% g)
find_flights_stops(Origin,Destination,Stops,Flights):-
    find_all_flights(Origin, Destination, AllPaths),
    findall(Path, 
        (member(Path, AllPaths),
         visits_all_stops(Path, Stops)),
        Flights).

visits_all_stops(Path, Stops):-
    get_visited_cities(Path, Cities),
    all_members(Stops, Cities).

get_visited_cities(Codes, Cities):-
    findall(City, 
        (member(Code, Codes), 
         (flight(City, _, _, Code, _, _); flight(_, City, _, Code, _, _))),
        AllCities),
    sort(AllCities, Cities).

all_members([], _).
all_members([H|T], List):-
    member(H, List),
    all_members(T, List).

% h)
find_circular_trip(MaxSize, Origin, Cycle):-
    dfs_circular(Origin, Origin, [Origin], [], MaxSize, Cycle),
    length(Cycle, Len),
    Len > 0.

dfs_circular(Current, Destination, Visited, Path, MaxSize, Path):-
    Current \= Destination,
    flight(Current, Destination, _, Code, _, _),
    length(Path, Len),
    Len < MaxSize.
dfs_circular(Current, Destination, Visited, Path, MaxSize, FinalPath):-
    flight(Current, Next, _, Code, _, _),
    \+ member(Next, Visited),
    length(Path, Len),
    Len < MaxSize,
    dfs_circular(Next, Destination, [Next|Visited], [Code|Path], MaxSize, FinalPath).

% i)
find_circular_trips(MaxSize, Origin, Cycles):-
    findall(Cycle, find_circular_trip(MaxSize, Origin, Cycle), Cycles).

% j)
strongly_connected(ListOfNodes):-
    ListOfNodes \= [],
    \+ (member(A, ListOfNodes), member(B, ListOfNodes), A \= B, \+ can_reach(A, B, ListOfNodes)).

can_reach(A, B, AllowedNodes):-
    can_reach_aux(A, B, AllowedNodes, [A]).

can_reach_aux(A, A, _, _).
can_reach_aux(Current, Destination, AllowedNodes, Visited):-
    flight(Current, Next, _, _, _, _),
    member(Next, AllowedNodes),
    \+ member(Next, Visited),
    can_reach_aux(Next, Destination, AllowedNodes, [Next|Visited]).

% k)
strongly_connected_components(Components):-
    get_all_nodes(AllNodes),
    findall(Component, 
        (subset(AllNodes, Component), 
         Component \= [],
         strongly_connected(Component),
         \+ (subset(AllNodes, Larger), 
             Larger \= Component,
             strictly_contains(Larger, Component),
             strongly_connected(Larger))),
        Components).

subset([], []).
subset([H|T], [H|R]):- subset(T, R).
subset([_|T], R):- subset(T, R).

strictly_contains(L1, L2):-
    \+ (member(X, L2), \+ member(X, L1)),
    member(Y, L1),
    \+ member(Y, L2).

% l)
bridges(ListOfBridges):-
    findall(Code, is_bridge(Code), ListOfBridges).

is_bridge(Code):-
    flight(Origin, Destination, _, Code, _, _),
    \+ in_cycle(Origin, Destination, Code).

in_cycle(Origin, Destination, ExcludeCode):-
    dfs_exclude(Origin, Destination, [Origin], ExcludeCode).

dfs_exclude(A, A, _, _).
dfs_exclude(Current, Destination, Visited, ExcludeCode):-
    flight(Current, Next, _, Code, _, _),
    Code \= ExcludeCode,
    \+ member(Next, Visited),
    dfs_exclude(Next, Destination, [Next|Visited], ExcludeCode).

