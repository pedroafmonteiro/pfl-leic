% Red Bull Air Race

% a)

% X is a pilot.
pilot(lamb).
pilot(besenyei).
pilot(chambliss).
pilot(maclean).
pilot(mangold).
pilot(jones).
pilot(bonhomme).

% X is a team.
team(breitling).
team(redbull).
team(mediterranean).
team(cobra).
team(matador).

% X belongs to Y
belongs(lamb, breitling).
belongs(besenyei, redbull).
belongs(chambliss, redbull).
belongs(maclean, mediterranean).
belongs(mangold, cobra).
belongs(jones, matador).
belongs(bonhomme, matador).

% X's aircraft is Y.
aircraft(lamb, mx2).
aircraft(besenyei, edge540).
aircraft(chambliss, edge540).
aircraft(maclean, edge540).
aircraft(mangold, edge540).
aircraft(jones, edge540).
aircraft(bonhomme, edge540).

% X is a circuit.

circuit(istanbul).
circuit(budapest).
circuit(porto).

% Pilot X won in Y.

pilotWon(jones, porto).
pilotWon(mangold, budapest).
pilotWon(mangold, istanbul).

% X has Y gates.
gates(istanbul, 9).
gates(budapest, 6).
gates(porto, 5).

% Team X won in Y.
teamWon(X, Y):- team(X), circuit(Y), belongs(P,X), pilotWon(P,Y).

% b)

% i.
% pilotWon(X,porto).

% ii.
% teamWon(X,porto).

% iii.
% gates(X,9).

% iv.
% aircraft(X, Y), Y \= edge450.

% v.
% pilotWon(X,C1), pilotWon(X,C2), C1 \= C2.

% vi.
% aircraft(P, A), pilot(P), pilotWon(P,porto).
