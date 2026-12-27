% Exp 14: University elective course advisory system
interest(student1, artificial_intelligence).
interest(student1, data_analysis).
skill(student1, python).
skill(student1, mathematics).

course(ai, [artificial_intelligence], [python,mathematics]).
course(machine_learning, [data_analysis,artificial_intelligence], [python,mathematics]).
course(web_development, [web], [html,css]).
course(data_visualization, [data_analysis], [python]).

recommend(Student,Course) :-
    interest(Student,I), course(Course,Interests,Skills),
    member(I,Interests), skill(Student,S), member(S,Skills).

% Query: ?- recommend(student1,Course).
