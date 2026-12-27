% Exp 8: Depth-first search
edge(a,b). edge(a,c). edge(b,d). edge(b,e). edge(c,f). edge(e,g).
connected(X,Y) :- edge(X,Y).
connected(X,Y) :- edge(Y,X).

dfs(Start,Goal,Path) :- dfs_visit(Start,Goal,[Start],Rev), reverse(Rev,Path).
dfs_visit(Goal,Goal,Visited,Visited).
dfs_visit(Node,Goal,Visited,Path) :-
    connected(Node,Next), \+ member(Next,Visited),
    dfs_visit(Next,Goal,[Next|Visited],Path).

% Query: ?- dfs(a,g,Path).
