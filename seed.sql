USE student_report;

-- Adds the subjects each student will be graded on
INSERT INTO subjects (subject_name)
VALUES
('DBMS'),
('Data Structures'),
('Discrete Mathematics'),
('Operating Systems'),
('Computer Networks');

-- Adds sample students
INSERT INTO students
(name, email, date_of_birth, department, semester)
VALUES
('Harry Potter', 'harry@gmail.com', '2007-06-17', 'CSE', 2),
('Ron Weasley', 'ron@gmail.com', '2007-03-01', 'CSE', 2),
('Hermione Granger', 'hermione@gmail.com', '2007-09-19', 'CSE', 2),
('Draco Malfoy', 'draco@gmail.com', '2007-05-05', 'CSE', 2),
('Neville Longbottom', 'neville@gmail.com', '2007-07-30', 'CSE', 2);

-- Adds each student's marks per subject (subject_id 1-5 = DBMS, Data Structures, Discrete Mathematics, Operating Systems, Computer Networks)
INSERT INTO marks (student_id, subject_id, marks_obtained)
VALUES
-- Harry Potter
(1, 1, 85),
(1, 2, 78),
(1, 3, 92),
(1, 4, 74),
(1, 5, 88),

-- Ron Weasley
(2, 1, 72),
(2, 2, 81),
(2, 3, 69),
(2, 4, 77),
(2, 5, 73),

-- Hermione Granger
(3, 1, 95),
(3, 2, 94),
(3, 3, 96),
(3, 4, 91),
(3, 5, 93),

-- Draco Malfoy
(4, 1, 65),
(4, 2, 58),
(4, 3, 71),
(4, 4, 62),
(4, 5, 68),

-- Neville Longbottom
(5, 1, 35),
(5, 2, 52),
(5, 3, 45),
(5, 4, 38),
(5, 5, 41);
