% Exp 7: BFS shortest path in an unweighted graph
edge(a,b). edge(a,c). edge(b,d). edge(c,e). edge(d,f). edge(e,f).
connected(X,Y) :- edge(X,Y).
connected(X,Y) :- edge(Y,X).

bfs(Start,Goal,Path) :- bfs_queue([[Start]],Goal,Rev), reverse(Rev,Path).
bfs_queue([[Goal|Rest]|_],Goal,[Goal|Rest]).
bfs_queue([[Node|Rest]|Queue],Goal,Path) :-
    findall([Next,Node|Rest],
       (connected(Node,Next), \+ member(Next,[Node|Rest])),
       NewPaths),
    append(Queue,NewPaths,Queue1),
    bfs_queue(Queue1,Goal,Path).

% Query: ?- bfs(a,f,Path).
