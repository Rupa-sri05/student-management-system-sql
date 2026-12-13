-- STUDENT MANAGEMENT SYSTEM USING SQL

CREATE DATABASE student_management;
USE student_management;

-- 1. Create Students table
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    email VARCHAR(100),
    department VARCHAR(50),
    age INT
);

-- 2. Create Courses table
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100)
);

-- 3. Create Enrollments table
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    marks INT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- 4. Insert student records
INSERT INTO Students VALUES
(1, 'Ravi', 'ravi@gmail.com', 'CSE', 21),
(2, 'Priya', 'priya@gmail.com', 'ECE', 22),
(3, 'Kiran', 'kiran@gmail.com', 'CSE', 20),
(4, 'Anu', 'anu@gmail.com', 'IT', 21);

-- 5. Insert course records
INSERT INTO Courses VALUES
(101, 'Database Management'),
(102, 'Python Programming'),
(103, 'Web Development');

-- 6. Insert enrollment records
INSERT INTO Enrollments VALUES
(1, 1, 101, 85),
(2, 2, 102, 90),
(3, 3, 101, 78),
(4, 4, 103, 88);

-- 7. Display all students
SELECT * FROM Students;

-- 8. Find CSE students
SELECT * FROM Students
WHERE department = 'CSE';

-- 9. Sort students by age
SELECT * FROM Students
ORDER BY age ASC;

-- 10. Update student details
UPDATE Students
SET age = 22
WHERE student_id = 1;

-- 11. Display student names and marks
SELECT Students.student_name,
       Courses.course_name,
       Enrollments.marks
FROM Enrollments
JOIN Students
ON Enrollments.student_id = Students.student_id
JOIN Courses
ON Enrollments.course_id = Courses.course_id;

-- 12. Find average marks
SELECT AVG(marks) AS average_marks
FROM Enrollments;

-- 13. Count students by department
SELECT department, COUNT(*) AS total_students
FROM Students
GROUP BY department;
