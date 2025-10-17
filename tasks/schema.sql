-- 🎉 Schema Creation - Task 1: Setting up the database structure
-- 📋 Type: Schema Definition
-- 🔢 Task No: 1
-- 📝 Task Description: Create tables for Students, Faculty, Departments, Courses, Enrollments, Attendance, and Grades with appropriate primary and foreign keys.
-- Create Database
CREATE DATABASE IF NOT EXISTS student_tracker;

USE student_tracker;

-- � Departments Table
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

-- 👩‍🏫 Faculty Table
CREATE TABLE Faculty (
    faculty_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    phone_number VARCHAR(15),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

-- � Students Table
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100),
    dob DATE,
    gender ENUM('M', 'F', 'O'),
    email VARCHAR(100),
    phone_number VARCHAR(15),
    address TEXT,
    admission_date DATE,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

-- 📚 Courses Table
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    faculty_id INT,
    FOREIGN KEY (faculty_id) REFERENCES Faculty(faculty_id)
);

-- 📝 Enrollments Table
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- 📅 Attendance Table
CREATE TABLE Attendance (
    attendance_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    attendance_date DATE,
    status ENUM('Present', 'Absent', 'Late'),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- 📊 Grades Table
CREATE TABLE Grades (
    grade_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    marks_obtained DECIMAL(5, 2),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- 🌱 Insert Sample Data
INSERT INTO
    Departments (department_id, department_name)
VALUES
    (1, 'Computer Science'),
    (2, 'Mathematics'),
    (3, 'Physics');

INSERT INTO
    Faculty (
        faculty_id,
        name,
        email,
        phone_number,
        department_id
    )
VALUES
    (
        1,
        'Dr. Alice Smith',
        'alice.smith@univ.edu',
        '9876543210',
        1
    ),
    (
        2,
        'Prof. John Brown',
        'john.brown@univ.edu',
        '8765432109',
        2
    );

INSERT INTO
    Students (
        student_id,
        name,
        dob,
        gender,
        email,
        phone_number,
        address,
        admission_date,
        department_id
    )
VALUES
    (
        1,
        'John Doe',
        '2000-05-15',
        'M',
        'john.doe@univ.edu',
        '1234567890',
        '123 Main St',
        '2023-08-01',
        1
    ),
    (
        2,
        'Jane Smith',
        '2001-07-20',
        'F',
        'jane.smith@univ.edu',
        '0987654321',
        '456 Oak Ave',
        '2023-08-01',
        2
    );

INSERT INTO
    Courses (course_id, course_name, faculty_id)
VALUES
    (1, 'Database Systems', 1),
    (2, 'Calculus I', 2);

INSERT INTO
    Enrollments (
        enrollment_id,
        student_id,
        course_id,
        enrollment_date
    )
VALUES
    (1, 1, 1, '2023-09-01'),
    (2, 2, 2, '2023-09-01');

INSERT INTO
    Attendance (
        attendance_id,
        student_id,
        course_id,
        attendance_date,
        status
    )
VALUES
    (1, 1, 1, '2023-10-01', 'Present'),
    (2, 1, 1, '2023-10-02', 'Absent');

INSERT INTO
    Grades (grade_id, student_id, course_id, marks_obtained)
VALUES
    (1, 1, 1, 85.50),
    (2, 2, 2, 90.00);