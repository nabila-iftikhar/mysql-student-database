-- ============================================================
-- Student Management Database (practice / portfolio project)
-- Author: Nabila Iftikhar
-- Tools: MySQL (XAMPP)
-- Sample data only -- created for learning purposes.
-- ============================================================

CREATE DATABASE IF NOT EXISTS student_management;
USE student_management;

-- Students table
CREATE TABLE students (
    student_id   INT AUTO_INCREMENT PRIMARY KEY,
    first_name   VARCHAR(50)  NOT NULL,
    last_name    VARCHAR(50)  NOT NULL,
    email        VARCHAR(100) NOT NULL UNIQUE,
    phone        VARCHAR(20),
    date_of_birth DATE,
    city         VARCHAR(50)  DEFAULT 'Lahore',
    admission_date DATE       NOT NULL
);

-- Courses table
CREATE TABLE courses (
    course_id    INT AUTO_INCREMENT PRIMARY KEY,
    course_code  VARCHAR(10)  NOT NULL UNIQUE,
    course_name  VARCHAR(100) NOT NULL,
    credit_hours INT          NOT NULL CHECK (credit_hours BETWEEN 1 AND 4),
    department   VARCHAR(50)  NOT NULL
);

-- Enrollments: many-to-many link between students and courses
CREATE TABLE enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id    INT NOT NULL,
    course_id     INT NOT NULL,
    semester      VARCHAR(20) NOT NULL,          -- e.g. 'Fall 2025'
    enrolled_on   DATE NOT NULL,
    UNIQUE KEY uq_student_course_semester (student_id, course_id, semester),
    CONSTRAINT fk_enroll_student FOREIGN KEY (student_id)
        REFERENCES students (student_id) ON DELETE CASCADE,
    CONSTRAINT fk_enroll_course FOREIGN KEY (course_id)
        REFERENCES courses (course_id) ON DELETE CASCADE
);

-- Results: marks per enrollment
CREATE TABLE results (
    result_id     INT AUTO_INCREMENT PRIMARY KEY,
    enrollment_id INT NOT NULL UNIQUE,
    midterm_marks DECIMAL(5,2) CHECK (midterm_marks BETWEEN 0 AND 100),
    final_marks   DECIMAL(5,2) CHECK (final_marks BETWEEN 0 AND 100),
    grade         CHAR(2),
    CONSTRAINT fk_result_enrollment FOREIGN KEY (enrollment_id)
        REFERENCES enrollments (enrollment_id) ON DELETE CASCADE
);

-- ------------------------------------------------------------
-- Sample data (practice data, not real students)
-- ------------------------------------------------------------
INSERT INTO students (first_name, last_name, email, phone, date_of_birth, city, admission_date) VALUES
('Ayesha',  'Khan',   'ayesha.khan@example.com',   '0300-1111111', '2003-05-14', 'Lahore',     '2021-09-01'),
('Ali',     'Raza',   'ali.raza@example.com',      '0300-2222222', '2002-11-02', 'Lahore',     '2021-09-01'),
('Fatima',  'Noor',   'fatima.noor@example.com',   '0300-3333333', '2003-01-25', 'Karachi',    '2022-09-01'),
('Usman',   'Tariq',  'usman.tariq@example.com',   '0300-4444444', '2002-07-19', 'Islamabad',  '2021-09-01'),
('Zainab',  'Ahmed',  'zainab.ahmed@example.com',  '0300-5555555', '2003-09-30', 'Lahore',     '2022-09-01'),
('Hassan',  'Ali',    'hassan.ali@example.com',    '0300-6666666', '2002-03-11', 'Faisalabad', '2021-09-01');

INSERT INTO courses (course_code, course_name, credit_hours, department) VALUES
('CS301', 'Database Systems',        3, 'Computer Science'),
('CS302', 'Operating Systems',       3, 'Computer Science'),
('IT201', 'Web Development',         3, 'Information Technology'),
('IT305', 'Data Analysis',           3, 'Information Technology'),
('CS401', 'Software Engineering',    3, 'Computer Science');

INSERT INTO enrollments (student_id, course_id, semester, enrolled_on) VALUES
(1, 1, 'Fall 2025', '2025-09-05'),
(1, 4, 'Fall 2025', '2025-09-05'),
(2, 1, 'Fall 2025', '2025-09-06'),
(2, 2, 'Fall 2025', '2025-09-06'),
(3, 1, 'Fall 2025', '2025-09-07'),
(3, 3, 'Fall 2025', '2025-09-07'),
(4, 1, 'Fall 2025', '2025-09-08'),
(4, 5, 'Fall 2025', '2025-09-08'),
(5, 3, 'Fall 2025', '2025-09-09'),
(5, 4, 'Fall 2025', '2025-09-09'),
(6, 2, 'Fall 2025', '2025-09-10'),
(6, 5, 'Fall 2025', '2025-09-10');

INSERT INTO results (enrollment_id, midterm_marks, final_marks, grade) VALUES
(1,  82, 88, 'A'),
(2,  76, 81, 'B'),
(3,  65, 70, 'B'),
(4,  58, 62, 'C'),
(5,  91, 94, 'A'),
(6,  85, 89, 'A'),
(7,  49, 55, 'C'),
(8,  72, 75, 'B'),
(9,  88, 90, 'A'),
(10, 79, 84, 'B'),
(11, 61, 66, 'C'),
(12, 70, 73, 'B');
