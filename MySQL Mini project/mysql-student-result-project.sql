CREATE DATABASE IF NOT EXISTS student_result_project;
USE student_result_project;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100),
    age INT,
    department VARCHAR(50)
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    credits INT
);

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    marks INT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

INSERT INTO Students VALUES
(1, 'Alice', 20, 'AIML'),
(2, 'Bob', 21, 'CSE'),
(3, 'Charlie', 22, 'ME');

INSERT INTO Courses VALUES
(101, 'DBMS', 4),
(102, 'AI', 3),
(103, 'ML', 3);

INSERT INTO Enrollments VALUES
(1, 1, 101, 85),
(2, 1, 102, 78),
(3, 2, 101, 88),
(4, 2, 103, 67),
(5, 3, 102, 90);

-- Find the List of all student with there enrolled course
SELECT s.name, c.course_name, e.marks
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Courses c ON e.course_id = c.course_id;

-- To find average marks of each student
SELECT s.name, AVG(e.marks) AS average_marks
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
GROUP BY s.name;

-- to find the list of student who score more than 80 marks
SELECT s.name, c.course_name, e.marks
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Courses c ON e.course_id = c.course_id
WHERE e.marks > 80;

-- To show coursewise average marks
SELECT c.course_name, AVG(e.marks) AS avg_marks
FROM Courses c
JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.course_name;

