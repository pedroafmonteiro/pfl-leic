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
book_genre(Title, Genre):-
	book(Title, _, _, _, Genres),
	member(Genre, Genres).

% question 2
author_wrote_book_at_age(Author, Title, Age):-
	author(AuthorID,Author,YearOfBirth,_),
	book(Title,AuthorID,YearOfRelease,_,_),
	Age is YearOfRelease - YearOfBirth.

% question 3
youngest_author(Author):-
	author_wrote_book_at_age(Author, _, Age),
	\+ (author_wrote_book_at_age(Author, _, Younger), Younger < Age),
	\+ (author_wrote_book_at_age(_, _, Youngest), Youngest < Age).

% question 4
genres(Title):-
	book(Title, _, _, _, Genres),
	member(Genre, Genres),
	write(Genre), nl,
	fail.
genres(_).

% question 5
filterArgs(Term, Indexes, NewTerm):-
	Term =.. [Functor|Args],
	filter_args(Args, 1, Indexes, NewArgs),
	NewTerm =.. [Functor|NewArgs].

filter_args([], _, _, []).
filter_args(_, _, [], []).
filter_args([Arg|Args], I, [I|Is], [Arg|Rest]):-
	I1 is I + 1,
	filter_args(Args, I1, Is, Rest).
filter_args([_|Args], I, [J|Is], Rest):-
	I < J,
	I1 is I + 1,
	filter_args(Args, I1, [J|Is], Rest).

% Part II: Sets and Logic

% question 6
diverse_books(Books):-
	findall(Title,
	(	book(Title, _, _, _, Genres),
		length(Genres, Count),
		\+ (	book(_, _, _, _, OtherGenres),
				length(OtherGenres, OtherCount),
				OtherCount > Count
			)
	),
	Books).

% question 7
country_authors(Country, Authors):-
	setof(Name,AuthorID^Year^author(AuthorID,Name,Year,Country),Authors).

% question 8
read_book(bernardete, 'The Firm').
read_book(bernardete, 'The Client').
read_book(clarice, 'The Firm').
read_book(clarice, 'Carrie').
read_book(deirdre, 'The Firm').
read_book(deirdre, 'Next').

popular(Title):-
	setof(Person, Book^read_book(Person, Book), People),
	length(People, TotalMembers),
	book(Title, _, _, _, _),
	findall(Reader, read_book(Reader, Title), Readers),
	length(Readers, Count),
	TotalMembers > 0,
	Count / TotalMembers >= 0.75.

% question 9
% d)

% question 10
% d)

% question 11
% d)

% question 12
:- op(730,xfx,wrote).
:- op(720,xfx,at).

Author wrote Book at Age:-
	author_wrote_book_at_age(Author,Book,Age).

% Part III: The Codex Puzzle

:-use_module(library(lists)).

% question 13
rotate(List, Position, Rotations, NewList):-
	nth1(Position, List, Dial, Rest),
	length(Dial, Len),
	Len > 0,
	Shift is Rotations mod Len,
	append(Front, Back, Dial),
	length(Front, Shift),
	append(Back, Front, RotatedDial),
	nth1(Position, NewList, RotatedDial, Rest).
