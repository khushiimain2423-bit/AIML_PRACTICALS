% Exp 11: Tic-Tac-Toe game agent (simple rule-based move selection)
% Board is a list of 9 cells: x, o, or e (empty).
win(B,P) :- line(A,C,D), nth1(A,B,P), nth1(C,B,P), nth1(D,B,P).
line(1,2,3). line(4,5,6). line(7,8,9).
line(1,4,7). line(2,5,8). line(3,6,9).
line(1,5,9). line(3,5,7).

winning_move(B,P,Pos) :-
    between(1,9,Pos), nth1(Pos,B,e),
    replace_nth(B,Pos,P,B2), win(B2,P), !.
replace_nth([_|T],1,X,[X|T]).
replace_nth([H|T],N,X,[H|R]) :- N>1, N1 is N-1, replace_nth(T,N1,X,R).

choose_move(B,P,Pos) :- winning_move(B,P,Pos), !.
choose_move(B,_,Pos) :- nth1(Pos,B,e), !.
% Example: ?- choose_move([x,x,e,o,o,e,e,e,e],x,Move).
