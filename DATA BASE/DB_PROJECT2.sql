--GROUPS_TABLE
CREATE TABLE groups (
group_id SERIAL PRIMARY KEY,
name VARCHAR(100) NOT NULL
);
--students table
CREATE TABLE students (
student_id SERIAL PRIMARY KEY ,
first_name VARCHAR(50) NOT NULL,
last_name VARCHAR(50) NOT NULL,
group_id INTEGER REFERENCES groups(group_id)
);
--teachers table
CREATE TABLE teachers(
teacher_id SERIAL PRIMARY KEY,
first_name VARCHAR(50) NOT NULL,
last_name VARCHAR(50) NOT NULL
);
--subjects_table
CREATE TABLE subjects(
subject_id SERIAL PRIMARY KEY,
title VARCHAR(50) NOT NULL
);
--create subject/teacher junction_table
CREATE TABLE subject_teacher(
subject_id INTEGER REFERENCES subjects(subject_id),
teacher_id INTEGER REFERENCES teachers(teacher_id),
group_id INTEGER REFERENCES groups(group_id),
PRIMARY KEY(subject_id,teacher_id,group_id)
);
--marks_table
CREATE TABLE marks (
mark_id SERIAL PRIMARY KEY,
student_id INTEGER REFERENCES students(student_id),
subject_id INTEGER REFERENCES subjects(subject_id),
date TIMESTAMP NOT NULL,
mark INTEGER NOT NULL,
CHECK(mark>=0 and mark<=100)
);
CREATE INDEX idx_marks_student ON marks(student_id);
CREATE INDEX idx_marks_subject ON marks(subject_id);
CREATE INDEX idx_students_group ON students(group_id);



