# University Academic Records Management System

An academic records management system for students, courses, enrolments and results — normalised relational design in MySQL, queried for institutional reporting.

> Practice / portfolio project. All names and records are sample data created for learning.

## Problem
A university department needs one organised place to store student records, the courses they enrol in each semester, and their marks — and to answer reporting questions like *"Who are the top students?"* and *"What is the average mark per course?"* without manual spreadsheets.

## Tools
- MySQL (via XAMPP / phpMyAdmin)
- SQL: DDL, foreign keys, joins, GROUP BY, subqueries, views

## Database design
Four tables with clear relationships:

| Table | Purpose | Key relationships |
|---|---|---|
| `students` | Student personal and admission details | Primary key `student_id`, unique `email` |
| `courses` | Course catalogue with credit hours | Primary key `course_id`, unique `course_code` |
| `enrollments` | Many-to-many link: which student takes which course, per semester | Foreign keys to `students` and `courses`; unique student+course+semester |
| `results` | Midterm/final marks and grade per enrolment | Foreign key to `enrollments` |

Design choices:
- **Normalised structure** — student and course details are stored once; enrolments link them, so there is no repeated data.
- **Integrity rules** — `NOT NULL`, `UNIQUE`, `CHECK` (marks 0–100, credit hours 1–4) and `ON DELETE CASCADE` foreign keys keep the data valid.
- **Reporting view** — `student_transcript` view combines all four tables for easy transcript queries.

## What the queries show (`queries.sql`)
1. Students with their courses — 3-table `INNER JOIN`
2. Results with calculated average marks
3. Top 3 students by overall average — `GROUP BY` + `ORDER BY` + `LIMIT`
4. Enrolments and average marks per course — `LEFT JOIN` + aggregation
5. Students per city
6. Students above the class average — subquery
7. Grade distribution
8. Reusable transcript view

## How to run
1. Start MySQL in XAMPP and open phpMyAdmin (or use the MySQL command line).
2. Run `schema.sql` — creates the `student_management` database, tables and sample data.
3. Run `queries.sql` — each numbered query answers one reporting question.

## Author
Nabila Iftikhar — Database & Data Analyst | Lab Instructor, Lahore, Pakistan

## Files in this repository

- [`schema.sql`](https://github.com/nabila-iftikhar/mysql-student-database/blob/main/schema.sql) — database schema + sample data
- [`queries.sql`](https://github.com/nabila-iftikhar/mysql-student-database/blob/main/queries.sql) — reporting queries
