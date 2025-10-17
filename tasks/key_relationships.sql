-- 🔑 Primary & Foreign Key Relationships - Task 7: Establishing data integrity
-- 📋 Type: Database Relationships
-- 🔢 Task No: 7
-- 📝 Task Description: Ensure students cannot enroll in the same course multiple times and link faculty members to the courses they teach. (Note: Relationships are primarily enforced in schema creation, but here are examples to demonstrate usage.)
-- 🎓 Ensure unique enrollments (prevent duplicates via composite unique key if needed)
ALTER TABLE
    Enrollments
ADD
    UNIQUE (student_id, course_id);

-- 👩‍🏫 Link faculty to courses (already via foreign key, but query to verify)
SELECT
    f.name AS faculty_name,
    c.course_name
FROM
    Faculty f
    JOIN Courses c ON f.faculty_id = c.faculty_id;