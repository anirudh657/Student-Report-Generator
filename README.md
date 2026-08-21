# Student Report Generator

A small MySQL project that models students, subjects, and marks, then
generates report-style queries: totals, percentages, pass/fail status,
GPA, subject toppers, and rank.

## Files

| File | Purpose |
| --- | --- |
| [schema.sql](schema.sql) | Creates the `student_report` database and the `students`, `subjects`, and `marks` tables |
| [seed.sql](seed.sql) | Inserts sample subjects, students, and marks data |
| [queries.sql](queries.sql) | Report queries: totals, percentage, pass/fail, GPA, subject toppers, ranking, single-student marksheet |

## Schema

- **students** — `student_id`, `name`, `email`, `date_of_birth`, `department`, `semester`
- **subjects** — `subject_id`, `subject_name`, `max_marks`, `pass_marks`
- **marks** — `mark_id`, `student_id` (FK), `subject_id` (FK), `marks_obtained`
  (one row per student per subject)

## Usage

Run the files in order against a MySQL server:

```bash
mysql -u <user> -p < schema.sql
mysql -u <user> -p < seed.sql
mysql -u <user> -p < queries.sql
```

## Reports included in queries.sql

1. Total marks per student
2. Total marks and percentage per student
3. Total marks, percentage, and PASS/FAIL result per student
4. GPA per student (grade points derived from marks per subject)
5. Top scorer in each subject
6. Student ranking by total marks
7. Full marksheet for a single student
