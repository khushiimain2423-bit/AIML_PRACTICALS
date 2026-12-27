% Exp 16: Semantic network and forward-chaining style inference
% Facts in a small semantic network
isa(robin,bird).
isa(bird,animal).
has_property(animal,needs_food).

% Derived relations (rules are evaluated when queried)
isa_transitive(X,Z) :- isa(X,Z).
isa_transitive(X,Z) :- isa(X,Y), isa_transitive(Y,Z).
has_property_transitive(X,P) :- has_property(X,P).
has_property_transitive(X,P) :- isa(X,Y), has_property_transitive(Y,P).
can_fly(X) :- isa_transitive(X,bird), \+ penguin(X).
penguin(pinguin).

% Queries: ?- isa_transitive(robin,animal).
% ?- has_property_transitive(robin,needs_food).
