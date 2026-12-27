% Exp 13: Blocks World state validation
% on(Block,Support), on_table(Block), clear(Block).
on(b,a).
on(c,b).
on_table(a).
clear(c).

valid_block(B) :- on_table(B).
valid_block(B) :- on(B,_).
valid_configuration :-
    \+ (on(X,Y), on(Y,X)),
    \+ (on(X,_), on_table(X)),
    \+ (on(X,_), on(X,_), X \= none),
    \+ (on_table(X), on_table(X), X \= none).
% Query: ?- valid_configuration. ?- on(c,b).
% Edit facts to represent another arrangement; each block should have one support.
