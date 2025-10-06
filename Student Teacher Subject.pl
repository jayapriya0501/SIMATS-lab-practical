% Student-Teacher-Subject-Code Database
student(s001, john).
student(s002, mary).
student(s003, bob).

teacher(t001, dr_smith).
teacher(t002, prof_jones).
teacher(t003, dr_brown).

subject(math, m101).
subject(physics, p201).
subject(chemistry, c301).

teaches(t001, m101).
teaches(t002, p201).
teaches(t003, c301).

enrolled(s001, m101).
enrolled(s001, p201).
enrolled(s002, c301).
enrolled(s003, m101).

% Find teacher of a student
student_teacher(StudentName, TeacherName) :-
    student(SID, StudentName),
    enrolled(SID, SubjectCode),
    teaches(TID, SubjectCode),
    teacher(TID, TeacherName).

% Find subjects taught by teacher
teacher_subjects(TeacherName, SubjectName) :-
    teacher(TID, TeacherName),
    teaches(TID, SubjectCode),
    subject(SubjectName, SubjectCode).

% Test queries
test_sts :-
    write('Student-Teacher relationships:'), nl,
    student_teacher(Student, Teacher),
    write(Student), write(' is taught by '), write(Teacher), nl,
    fail.
test_sts.

:- test_sts.