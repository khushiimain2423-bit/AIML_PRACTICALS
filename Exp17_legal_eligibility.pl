% Exp 17: Legal eligibility checker (illustrative educational rules)
% eligibility(Person, Activity) uses age facts below.
age(riya,19).
age(aman,16).
age(neha,22).

eligible(P,voting) :- age(P,A), A >= 18.
eligible(P,driving_learner_permit) :- age(P,A), A >= 16.
eligible(P,driving_full_license) :- age(P,A), A >= 18.

% Rules are simplified examples, not legal advice; actual requirements vary.
% Query: ?- eligible(riya,Activity).
