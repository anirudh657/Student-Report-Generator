CREATE DATABASE student_report;
USE student_report;
SELECT DATABASE();
CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    date_of_birth DATE,
    department VARCHAR(50),
    semester INT
);
DESC students;
CREATE TABLE subjects (
    subject_id INT PRIMARY KEY AUTO_INCREMENT,
    subject_name VARCHAR(100) NOT NULL,
    max_marks INT DEFAULT 100,
    pass_marks INT DEFAULT 40
);

INSERT INTO subjects (subject_name)
VALUES
('DBMS'),
('Data Structures'),
('Discrete Mathematics'),
('Operating Systems'),
('Computer Networks');
SELECT * FROM subjects;
CREATE TABLE marks (
    mark_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    subject_id INT NOT NULL,
    marks_obtained DECIMAL(5,2) NOT NULL,

    FOREIGN KEY (student_id)
        REFERENCES students(student_id),

    FOREIGN KEY (subject_id)
        REFERENCES subjects(subject_id),

    UNIQUE (student_id, subject_id)
);
SELECT * FROM MARKS;
DESC marks;
INSERT INTO students
(name, email, date_of_birth, department, semester)
VALUES
('Harry Potter', 'harry@gmail.com', '2007-06-17', 'CSE', 2),
('Ron Weasley', 'ron@gmail.com', '2007-03-01', 'CSE', 2),
('Hermione Granger', 'hermione@gmail.com', '2007-09-19', 'CSE', 2),
('Draco Malfoy', 'draco@gmail.com', '2007-05-05', 'CSE', 2),
('Neville Longbottom', 'neville@gmail.com', '2007-07-30', 'CSE', 2);
SELECT * FROM students;
INSERT INTO marks (student_id, subject_id, marks_obtained)
VALUES
(1, 1, 85),
(1, 2, 78),
(1, 3, 92),
(1, 4, 74),
(1, 5, 88),

(2, 1, 72),
(2, 2, 81),
(2, 3, 69),
(2, 4, 77),
(2, 5, 73),

(3, 1, 95),
(3, 2, 94),
(3, 3, 96),
(3, 4, 91),
(3, 5, 93),

(4, 1, 65),
(4, 2, 58),
(4, 3, 71),
(4, 4, 62),
(4, 5, 68),

(5, 1, 35),
(5, 2, 52),
(5, 3, 45),
(5, 4, 38),
(5, 5, 41);
SELECT * FROM MARKS;
USE student_report;
SELECT
    s.name,
    sub.subject_name,
    m.marks_obtained
FROM marks m
JOIN students s
    ON m.student_id = s.student_id
JOIN subjects sub
    ON m.subject_id = sub.subject_id
ORDER BY s.student_id, sub.subject_id;
-- This will tell total marks obtained by each student in each subject.

SELECT
    s.student_id,
    s.name,
    SUM(m.marks_obtained) AS total_marks
FROM students s
JOIN marks m
    ON s.student_id = m.student_id
GROUP BY s.student_id, s.name -- groups all mark rows per student so SUM() aggregates correctly (must include every non-aggregated selected column)
ORDER BY s.student_id ASC; -- sorts the final results by student_id in ascending order

--THIS query will give the total marks obtained by each student across all subjects.

SELECT
    s.student_id,
    s.name,
    SUM(marks_obtained) as total_marks,
    (SUM(m.marks_obtained) / 500) * 100 AS percentage
FROM students s
JOIN marks m
on s.student_id = m.student_id
GROUP BY s.student_id,s.name
ORDER BY s.student_id ASC;    
    
--THIS QUERY WILL GIVE THE PERCENTAGE OF EACH STUDENT ACROSS ALL SUBJECTS.

SELECT
s.student_id,
s.name,
SUM(m.marks_obtained) AS total_marks,
SUM((m.marks_obtained) / 500) * 100 AS PERCENTAGE,
CASE
   WHEN MIN(m.marks_obtained) < 40 THEN 'FAIL'
   ELSE'PASS'
END AS RESULT   
FROM students s
JOIN marks m
ON s.student_id= m.student_id
GROUP by s.student_id , s.name
ORDER BY s.student_id ASC ;
-- this query will give the result of each student across all subjects. If any subject marks are less than 40 then the student will be considered as FAIL otherwise PASS.





