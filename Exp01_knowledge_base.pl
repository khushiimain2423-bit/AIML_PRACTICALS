% Exp 1: Student-Course Knowledge Base
% Run with SWI-Prolog. Example queries are at the bottom.
student(aarav).
student(riya).
student(aman).
course(ai).
course(java).
course(database).
enrolled(aarav, ai).
enrolled(aarav, java).
enrolled(riya, database).
enrolled(aman, ai).
likes(riya, java).

studies(Student, Course) :- enrolled(Student, Course).
classmate(X, Y) :- enrolled(X, C), enrolled(Y, C), X \= Y.

% Queries:
% ?- enrolled(aarav, What).
% ?- studies(riya, database).
% ?- classmate(aarav, aman).
