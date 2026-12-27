% Exp 10: Rule-based fault diagnosis expert system
symptom(car_wont_start).
symptom(engine_clicking).
symptom(headlights_dim).

diagnosis(battery_problem) :-
    symptom(car_wont_start), symptom(engine_clicking).
diagnosis(weak_battery) :-
    symptom(headlights_dim), symptom(car_wont_start).
diagnosis(starter_motor_problem) :-
    symptom(car_wont_start), \+ symptom(headlights_dim),
    \+ symptom(engine_clicking).

% Query: ?- diagnosis(Problem).
% Change/add symptom facts to test other cases.
