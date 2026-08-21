USE student_report;

-- Calculates each student's total marks across all subjects
SELECT
    s.student_id,
    s.name,
    SUM(m.marks_obtained) AS total_marks
FROM students s
JOIN marks m
    ON s.student_id = m.student_id
GROUP BY s.student_id, s.name
ORDER BY s.student_id ASC;

-- Calculates each student's total marks and overall percentage (out of 500)
SELECT
    s.student_id,
    s.name,
    SUM(marks_obtained) as total_marks,
    (SUM(m.marks_obtained) / 500) * 100 AS PERCENTAGE
FROM students s
JOIN marks m
on s.student_id = m.student_id
GROUP BY s.student_id ,s.name
ORDER BY s.student_id ASC;

-- Calculates total marks and percentage, and flags each student PASS/FAIL based on their lowest subject score
SELECT
s.student_id,
s.name,
SUM(marks_obtained) AS total_marks,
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

-- Converts each subject's marks into grade points and averages them into a GPA per student
SELECT
s.student_id,s.name,
AVG(
case
WHEN m.marks_obtained>=90 then 10
WHEN m.marks_obtained>=80 then 9
WHEN m.marks_obtained>=70 then 8
WHEN m.marks_obtained>=60 then 7
WHEN m.marks_obtained>=50 then 6
WHEN m.marks_obtained>=40 then 5
ELSE 0
END
) AS GPA
FROM students s
join marks m
on s.student_id = m.student_id
GROUP by s.student_id,s.name
ORDER BY s.student_id ASC;

-- Finds the top scorer(s) in each subject by matching the highest marks obtained for that subject
SELECT
sub.subject_id,
s.name,
m.marks_obtained
FROM marks m
JOIN students s
ON m.student_id = s.student_id
JOIN subjects sub
ON m.subject_id = sub.subject_id
WHERE m.marks_obtained= (
SELECT MAX(m2.marks_obtained)
FROM marks m2
WHERE m2.subject_id = m.subject_id
)
ORDER BY m.marks_obtained DESC ;

-- Ranks all students by total marks, highest total first
SELECT
    s.student_id,
    s.name,
    SUM(m.marks_obtained) AS total_marks,
    (SUM(m.marks_obtained) / 500) * 100 AS percentage,
    RANK() OVER (
        ORDER BY SUM(m.marks_obtained) DESC
    ) AS student_rank
FROM students s
JOIN marks m
    ON s.student_id = m.student_id
GROUP BY s.student_id, s.name
ORDER BY student_rank ASC;

-- Shows the subject-wise marksheet for a single student (student_id = 1)
SELECT
    s.student_id,
    s.name,
    sub.subject_name,
    m.marks_obtained
FROM students s
JOIN marks m
    ON s.student_id = m.student_id
JOIN subjects sub
    ON m.subject_id = sub.subject_id
WHERE s.student_id = 1
ORDER BY sub.subject_id ASC;
