DROP DATABASE IF EXISTS OnlineLearning;
CREATE DATABASE OnlineLearning;
USE OnlineLearning;

CREATE TABLE IF NOT EXISTS Student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    dob DATE,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS Course (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    description TEXT,
    lessons_count INT
);

CREATE TABLE IF NOT EXISTS Instructor (
    instructor_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS Enrollment (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enroll_date DATE,
    UNIQUE(student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

CREATE TABLE IF NOT EXISTS Result (
    result_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    midterm_score DECIMAL(4,2) CHECK (midterm_score >= 0 AND midterm_score <= 10),
    final_score DECIMAL(4,2) CHECK (final_score >= 0 AND final_score <= 10),
    UNIQUE(student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

INSERT INTO Student (full_name, dob, email) VALUES 
('Nguyen Gia Bao', '2005-10-20', 'bao.ng@student.ptit.edu.vn'),
('Tran Thi A', '2005-01-15', 'a.tran@gmail.com'),
('Le Van B', '2005-05-20', 'b.le@gmail.com'),
('Pham Minh C', '2004-12-30', 'c.pham@gmail.com'),
('Hoang An D', '2005-08-12', 'd.hoang@gmail.com');

INSERT INTO Course (course_name, description, lessons_count) VALUES 
('Co so du lieu', 'Hoc ve SQL va thiet ke DB', 15),
('Lap trinh C', 'Ngon ngu lap trinh can ban', 20),
('Web Front-end', 'HTML, CSS va JS', 18),
('Mang may tinh', 'Ly thuyet ve TCP/IP', 12),
('Ky nang mem', 'Cach thuyet trinh va lam viec nhom', 10);

INSERT INTO Instructor (full_name, email) VALUES 
('Thay Quynh', 'quynh.teacher@ptit.edu.vn'),
('Co Lan', 'lan.co@ptit.edu.vn'),
('Thay Nam', 'nam.thay@ptit.edu.vn'),
('Co Mai', 'mai.co@ptit.edu.vn'),
('Thay Hung', 'hung.thay@ptit.edu.vn');

INSERT INTO Enrollment (student_id, course_id, enroll_date) VALUES 
(1, 1, '2026-04-01'),
(1, 2, '2026-04-01'),
(2, 1, '2026-04-02'),
(3, 3, '2026-04-03'),
(4, 4, '2026-04-05');

INSERT INTO Result (student_id, course_id, midterm_score, final_score) VALUES 
(1, 1, 8.5, 9.0),
(1, 2, 7.0, 8.0),
(2, 1, 6.5, 7.5),
(3, 3, 9.0, 9.5),
(4, 4, 5.5, 6.0);

UPDATE Student SET email = 'giabao.new@gmail.com' WHERE student_id = 1;
UPDATE Course SET description = 'Hoc chuyen sau ve SQL Server' WHERE course_id = 1;
UPDATE Result SET final_score = 10.0 WHERE student_id = 1 AND course_id = 1;

DELETE FROM Result WHERE student_id = 4 AND course_id = 4;
DELETE FROM Enrollment WHERE student_id = 4 AND course_id = 4;

SELECT * FROM Student;
SELECT * FROM Instructor;
SELECT * FROM Course;
SELECT * FROM Enrollment;
SELECT * FROM Result;