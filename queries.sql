-- ============================================================
-- Reporting queries for the Student Management Database
-- Practice / portfolio project -- sample data only.
-- Run schema.sql first.
-- ============================================================
USE student_management;

-- 1) All students with their courses (INNER JOIN across 3 tables)
SELECT s.student_id,
       CONCAT(s.first_name, ' ', s.last_name) AS student_name,
       c.course_code,
       c.course_name,
       e.semester
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
JOIN courses c     ON c.course_id  = e.course_id
ORDER BY student_name, c.course_code;

-- 2) Student results with average marks (join + calculated column)
SELECT CONCAT(s.first_name, ' ', s.last_name) AS student_name,
       c.course_name,
       r.midterm_marks,
       r.final_marks,
       ROUND((r.midterm_marks + r.final_marks) / 2, 2) AS average_marks,
       r.grade
FROM results r
JOIN enrollments e ON e.enrollment_id = r.enrollment_id
JOIN students s    ON s.student_id    = e.student_id
JOIN courses c     ON c.course_id     = e.course_id
ORDER BY average_marks DESC;

-- 3) Top 3 students by overall average (GROUP BY + ORDER BY + LIMIT)
SELECT CONCAT(s.first_name, ' ', s.last_name) AS student_name,
       COUNT(r.result_id) AS courses_completed,
       ROUND(AVG((r.midterm_marks + r.final_marks) / 2), 2) AS overall_average
FROM students s
JOIN enrollments e ON e.student_id    = s.student_id
JOIN results r     ON r.enrollment_id = e.enrollment_id
GROUP BY s.student_id, student_name
ORDER BY overall_average DESC
LIMIT 3;

-- 4) Enrolments and average marks per course (GROUP BY course)
SELECT c.course_code,
       c.course_name,
       COUNT(e.enrollment_id) AS total_enrollments,
       ROUND(AVG((r.midterm_marks + r.final_marks) / 2), 2) AS course_average
FROM courses c
LEFT JOIN enrollments e ON e.course_id     = c.course_id
LEFT JOIN results r     ON r.enrollment_id = e.enrollment_id
GROUP BY c.course_id, c.course_code, c.course_name
ORDER BY total_enrollments DESC;

-- 5) Students per city (simple aggregation)
SELECT city, COUNT(*) AS total_students
FROM students
GROUP BY city
ORDER BY total_students DESC;

-- 6) Students who scored above the class average (subquery)
SELECT CONCAT(s.first_name, ' ', s.last_name) AS student_name,
       c.course_name,
       ROUND((r.midterm_marks + r.final_marks) / 2, 2) AS average_marks
FROM results r
JOIN enrollments e ON e.enrollment_id = r.enrollment_id
JOIN students s    ON s.student_id    = e.student_id
JOIN courses c     ON c.course_id     = e.course_id
WHERE (r.midterm_marks + r.final_marks) / 2 >
      (SELECT AVG((midterm_marks + final_marks) / 2) FROM results)
ORDER BY average_marks DESC;

-- 7) Grade distribution (COUNT with GROUP BY)
SELECT grade, COUNT(*) AS total_students
FROM results
GROUP BY grade
ORDER BY grade;

-- 8) A reusable view: student transcript summary
CREATE OR REPLACE VIEW student_transcript AS
SELECT s.student_id,
       CONCAT(s.first_name, ' ', s.last_name) AS student_name,
       c.course_code,
       c.course_name,
       e.semester,
       r.grade,
       ROUND((r.midterm_marks + r.final_marks) / 2, 2) AS average_marks
FROM students s
JOIN enrollments e ON e.student_id    = s.student_id
JOIN courses c     ON c.course_id     = e.course_id
LEFT JOIN results r ON r.enrollment_id = e.enrollment_id;

SELECT * FROM student_transcript ORDER BY student_name, course_code;
