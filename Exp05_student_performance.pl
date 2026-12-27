% Exp 5: Student performance classification
% score(Student, Marks out of 100).
score(aarav,92).
score(riya,76).
score(aman,32).
score(neha,85).
score(karan,48).

topper(S) :- score(S,M), M >= 85.
average(S) :- score(S,M), M >= 40, M < 85.
fail(S) :- score(S,M), M < 40.

classification(S,topper) :- topper(S).
classification(S,average) :- average(S).
classification(S,fail) :- fail(S).

% Queries: ?- classification(aarav,Category).
% ?- topper(Student). ?- fail(Student).
