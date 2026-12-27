% Exp 15: Resolution and unification demonstration
% Knowledge: All humans are mortal. Socrates is human.
human(socrates).
mortal(X) :- human(X).

% Query goal: mortal(socrates).
% Prolog proves it by unifying X with socrates and resolving the rule
% mortal(X) :- human(X) against the fact human(socrates).
% Try: ?- mortal(socrates).
