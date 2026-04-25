CREATE DATABASE online_learning;
USE online_learning;

--  BẢNG STUDENT
CREATE TABLE Student (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    birth_date DATE NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

-- BẢNG INSTRUCTOR
CREATE TABLE Instructor (
    instructor_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

-- BẢNG COURSE
CREATE TABLE Course (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    description VARCHAR(255),
    total_sessions INT NOT NULL CHECK (total_sessions > 0),
    instructor_id INT NOT NULL,
    
    FOREIGN KEY (instructor_id)
    REFERENCES Instructor(instructor_id)
);

-- BẢNG ENROLLMENT
CREATE TABLE Enrollment (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enroll_date DATE DEFAULT (CURRENT_DATE),

    UNIQUE (student_id, course_id),

    FOREIGN KEY (student_id)
    REFERENCES Student(student_id),

    FOREIGN KEY (course_id)
    REFERENCES Course(course_id)
);

-- BẢNG RESULT
CREATE TABLE Result (
    result_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,

    midterm_score DECIMAL(4,2) CHECK (midterm_score BETWEEN 0 AND 10),
    final_score DECIMAL(4,2) CHECK (final_score BETWEEN 0 AND 10),

    UNIQUE (student_id, course_id),

    FOREIGN KEY (student_id)
    REFERENCES Student(student_id),

    FOREIGN KEY (course_id)
    REFERENCES Course(course_id)
);

-- NHẬP DỮ LIỆU BAN ĐẦU

-- 1. STUDENT
INSERT INTO Student (full_name, birth_date, email) 
VALUES
	('Nguyen Van A', '2003-01-10', 'a@gmail.com'),
	('Tran Thi B', '2002-05-15', 'b@gmail.com'),
	('Le Van C', '2003-08-21', 'c@gmail.com'),
	('Pham Thi D', '2001-11-30', 'd@gmail.com'),
	('Hoang Van E', '2002-07-12', 'e@gmail.com');

-- 2. INSTRUCTOR
INSERT INTO Instructor (full_name, email) 
VALUES
	('Dr. Nguyen Minh', 'minh@uni.edu'),
	('Ms. Tran Hoa', 'hoa@uni.edu'),
	('Mr. Le Tuan', 'tuan@uni.edu'),
	('Dr. Pham Long', 'long@uni.edu'),
	('Ms. Hoang Mai', 'mai@uni.edu');

-- 3. COURSE
INSERT INTO Course (course_name, description, total_sessions, instructor_id) 
VALUES
	('Database Systems', 'Learn SQL and database design', 20, 1),
	('Web Development', 'HTML CSS JavaScript', 25, 2),
	('Python Programming', 'Programming with Python', 18, 3),
	('Data Structures', 'Learn algorithms and structures', 22, 4),
	('Machine Learning', 'Introduction to AI', 30, 5);

-- 4. ENROLLMENT
INSERT INTO Enrollment (student_id, course_id) 
VALUES
	(1,1),
	(1,2),
	(2,1),
	(2,3),
	(3,4),
	(4,5),
	(5,2),
	(5,3);

-- 5. RESULT
INSERT INTO Result (student_id, course_id, midterm_score, final_score) 
VALUES
	(1,1,8.0,9.0),
	(1,2,7.5,8.5),
	(2,1,6.0,7.0),
	(2,3,9.0,9.5),
	(3,4,8.0,8.0),
	(4,5,7.0,8.0),
	(5,2,6.5,7.5),
(5,3,9.0,10.0);