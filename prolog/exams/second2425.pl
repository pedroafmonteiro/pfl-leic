% Part I: Books and Authors

% author(AuthorID, Name, YearOfBirth, CountryOfBirth).
author(1, 'John Grisham', 1955, 'USA').
author(2, 'Wilbur Smith', 1933, 'Zambia').
author(3, 'Stephen King', 1947, 'USA').
author(4, 'Michael Crichton', 1942, 'USA').
% book(Title, AuthorID, YearOfRelease, Pages, Genres).
book('The Firm', 1, 1991, 432, ['Legal thriller']).
book('The Client', 1, 1993, 422, ['Legal thriller']).
book('The Runaway Jury', 1, 1996, 414, ['Legal thriller']).
book('The Exchange', 1, 2023, 338, ['Legal thriller']).
book('Carrie', 3, 1974, 199, ['Horror']).
book('The Shining', 3, 1977, 447, ['Gothic novel', 'Horror', 'Psychological horror']).
book('Under the Dome', 3, 2009, 1074, ['Science fiction', 'Political']).
book('Doctor Sleep', 3, 2013, 531, ['Horror', 'Gothic', 'Dark fantasy']).
book('Jurassic Park', 4, 1990, 399, ['Science fiction']).
book('Prey', 4, 2002, 502, ['Science fiction', 'Techno-thriller', 'Horror', 'Nanopunk']).
book('Next', 4, 2006, 528, ['Science fiction', 'Techno-thriller', 'Satire']).

% question 1
book_author(Title, Author):-
	author(AuthorID,Author,_,_),
	book(Title,AuthorID,_,_,_).

% question 2
multi_genre_book(Title):-
	book(Title,_,_,_,[_, _ | _]).

% question 3
shared_genres(Title1, Title2, CommonGenres):-
	book(Title1,_,_,_,Genres1),
	book(Title2,_,_,_,Genres2),
	shared_genres_aux(Genres1, Genres2, CommonGenres).

shared_genres_aux([], _, []).
shared_genres_aux([H|T], List, [H|R]):-
	member(H,List), !,
	shared_genres_aux(T,List,R).
shared_genres_aux([_|T], List, R):-
	shared_genres_aux(T, List, R).

% question 4
similarity(Title1, Title2, Similarity):-
	book(Title1,_,_,_,Genres1),
	book(Title2,_,_,_,Genres2),
	length(Genres1,Len1),
	length(Genres2,Len2),
	shared_genres_aux(Genres1,Genres2,CommonGenres),
	length(CommonGenres,CommonLen),
	UnionLen is Len1 + Len2 - CommonLen,
	Similarity is CommonLen / UnionLen.

% question 5
% a)

% Part II: Secret Santa

% gives_gift_to(Giver, Gift, Receiver)
gives_gift_to(bernardete, 'The Exchange', celestina).
gives_gift_to(celestina, 'The Brethren', eleuterio).
gives_gift_to(eleuterio, 'The Summons', felismina).
gives_gift_to(felismina, 'River God', juvenaldo).
gives_gift_to(juvenaldo, 'Seventh Scroll', leonilde).
gives_gift_to(leonilde, 'Sunbird', bernardete).
gives_gift_to(marciliano, 'Those in Peril', nivaldo).
gives_gift_to(nivaldo, 'Vicious Circle', sandrino).
gives_gift_to(sandrino, 'Predator', marciliano).

% question 6
circle_size(Person, Size):-
	gives_gift_to(Person, _, Next),
	circle_size_aux(Next, Person, 1, Size).

circle_size_aux(Target, Target, Count, Count).
circle_size_aux(Current, Target, Acc, Size):-
	Current \= Target,
	gives_gift_to(Current, _, Next),
	Acc1 is Acc + 1,
	circle_size_aux(Next, Target, Acc1, Size).

% question 7
largest_circle(People):-
	findall(Size-SortMembers, (
		gives_gift_to(Person, _, _),
		circle_members(Person, Circle),
		sort(Circle, SortMembers),
		length(Circle, Size)
	), AllCircles),
	sort(AllCircles, UniqueCircles),
	last_elem(UniqueCircles, MaxSize-_),
	member(MaxSize-People, UniqueCircles).

last_elem([X], X).
last_elem([_|T], X) :-
	last_elem(T, X).

circle_members(Person, [Person|Rest]):-
	gives_gift_to(Person, _, Next),
	circle_members_aux(Next, Person, Rest).

circle_members_aux(Target, Target, []).
circle_members_aux(Current, Target, [Current|Rest]):-
	Current \= Target,
	gives_gift_to(Current, _, Next),
	circle_members_aux(Next, Target, Rest).