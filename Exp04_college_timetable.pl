% Exp 4: College timetable knowledge base
% timetable(Day, Time, Subject, Faculty, Room).
timetable(monday, 9, ai, 'Dr Sharma', lab1).
timetable(monday, 10, java, 'Prof Verma', room2).
timetable(tuesday, 9, database, 'Dr Singh', lab2).
timetable(tuesday, 10, ai, 'Dr Sharma', room1).
timetable(wednesday, 11, java, 'Prof Verma', lab1).

faculty_teaches(F,S) :- timetable(_,_,S,F,_).
subject_in_room(S,R) :- timetable(_,_,S,_,R).
faculty_at(F,D,T) :- timetable(D,T,_,F,_).
class_in_room(D,T,R) :- timetable(D,T,_,_,R).

% Queries: ?- faculty_teaches('Dr Sharma', Subject).
% ?- subject_in_room(ai, Room). ?- faculty_at(F,monday,9).
