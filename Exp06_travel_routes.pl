% Exp 6: Route recommendation using city connections
road(delhi,agra).
road(agra,jaipur).
road(delhi,kanpur).
road(kanpur,lucknow).
road(lucknow,varanasi).
road(jaipur,udaipur).
road(X,Y) :- road(Y,X).

route(Start,Goal,Path) :- route_search(Start,Goal,[Start],Rev), reverse(Rev,Path).
route_search(Goal,Goal,Visited,Visited).
route_search(Current,Goal,Visited,Path) :-
    road(Current,Next), \+ member(Next,Visited),
    route_search(Next,Goal,[Next|Visited],Path).

% Query: ?- route(delhi,udaipur,Path).
