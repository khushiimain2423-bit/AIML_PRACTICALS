% Exp 2: Arithmetic, factorial and Fibonacci
add(A,B,R) :- R is A+B.
subtract(A,B,R) :- R is A-B.
multiply(A,B,R) :- R is A*B.
divide(_,0,_) :- !, fail.
divide(A,B,R) :- R is A/B.

factorial(0,1).
factorial(N,F) :- N > 0, N1 is N-1, factorial(N1,F1), F is N*F1.

fib(0,0).
fib(1,1).
fib(N,F) :- N > 1, A is N-1, B is N-2, fib(A,FA), fib(B,FB), F is FA+FB.

fib_series(N, List) :- N >= 0, fib_list(0,N,List).
fib_list(I,N,[]) :- I >= N, !.
fib_list(I,N,[F|T]) :- fib(I,F), I1 is I+1, fib_list(I1,N,T).

% Queries: ?- factorial(5,F). ?- fib_series(8,L). ?- add(4,5,R).
