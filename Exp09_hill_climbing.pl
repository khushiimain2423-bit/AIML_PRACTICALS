% Exp 9: Hill climbing for maximizing f(x)=-(x-5)^2+25
% Search over integer x values from 0 to 10.
value(X,Y) :- Y is -((X-5)*(X-5))+25.
neighbors(X,[L,R]) :- L is X-1, R is X+1.
hill_climb(X,BestX,BestY) :-
    value(X,Y), neighbors(X,Ns),
    findall(V-N, (member(N,Ns), N>=0, N=<10, value(N,V), V>Y), Better),
    ( Better=[] -> BestX=X, BestY=Y
    ; sort(Better,Sorted), last(Sorted,_-Next), hill_climb(Next,BestX,BestY)
    ).
% Query: ?- hill_climb(0,X,Value).
