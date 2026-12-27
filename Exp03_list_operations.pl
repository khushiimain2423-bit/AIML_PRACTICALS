% Exp 3: Append, reverse, member search and list length
my_append([], L, L).
my_append([H|T], L, [H|R]) :- my_append(T,L,R).

my_reverse([], []).
my_reverse([H|T], R) :- my_reverse(T,RT), my_append(RT,[H],R).

my_member(X,[X|_]).
my_member(X,[_|T]) :- my_member(X,T).

my_length([],0).
my_length([_|T],N) :- my_length(T,N1), N is N1+1.

% Queries: ?- my_append([1,2],[3,4],R).
% ?- my_reverse([a,b,c],R). ?- my_member(2,[1,2,3]).
% ?- my_length([a,b,c],N).
