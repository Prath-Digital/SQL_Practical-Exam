-- 🚀 CRUD Operations - Task 2: Basic data manipulation
-- 📋 Type: CRUD
-- 🔢 Task No: 2
-- 📝 Task Description: Implement Create, Read, Update, and Delete operations for managing student records.
-- 🎉 Insert new students, faculty members, courses, and enrollments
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
        3,
        'Mike Wilson',
        '2000-03-10',
        'M',
        'mike.wilson@univ.edu',
        '1112223333',
        '789 Pine Rd',
        '2023-08-01',
        1
    );

-- 🔄 Update student records when they change contact details
UPDATE
    Students
SET
    email = 'mike.w@univ.edu',
    phone_number = '3332221111'
WHERE
    student_id = 3;

-- 🗑️ Delete students who have dropped out
DELETE FROM
    Students
WHERE
    student_id = 3;

-- Use with caution