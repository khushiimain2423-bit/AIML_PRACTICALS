% Exp 12: Water Jug Problem (4-litre and 3-litre jugs; target 2)
% State is state(AmountIn4L, AmountIn3L).
move(state(X,Y),state(4,Y)) :- X<4.                 % Fill 4L
move(state(X,Y),state(X,3)) :- Y<3.                 % Fill 3L
move(state(X,Y),state(0,Y)) :- X>0.                 % Empty 4L
move(state(X,Y),state(X,0)) :- Y>0.                 % Empty 3L
move(state(X,Y),state(X1,Y1)) :- X>0,Y<3, T is min(X,3-Y), X1 is X-T,Y1 is Y+T.
move(state(X,Y),state(X1,Y1)) :- Y>0,X<4, T is min(Y,4-X), X1 is X+T,Y1 is Y-T.

solve_jugs(Path) :- search([state(0,0)],state(2,_),Rev), reverse(Rev,Path).
search([S|Visited],Goal,[S|Visited]) :- S=Goal.
search([S|Visited],Goal,Path) :-
    move(S,Next), \+ member(Next,Visited),
    search([Next,S|Visited],Goal,Path).
% Query: ?- solve_jugs(Path).
