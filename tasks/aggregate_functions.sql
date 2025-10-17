-- 📏 Aggregate Functions - Task 6: Using SUM, AVG, MAX, MIN, COUNT
-- 📋 Type: Aggregation
-- 🔢 Task No: 6
-- 📝 Task Description: Perform calculations to derive insights from data.
-- 📊 Find average attendance percentage
SELECT
    AVG(
        CASE
            WHEN a.status = 'Present' THEN 1
            ELSE 0
        END
    ) * 100 AS avg_attendance
FROM
    Attendance a
    JOIN Enrollments e ON a.student_id = e.student_id
    AND a.course_id = e.course_id;

-- 🎯 Identify highest and lowest marks obtained in each course
SELECT
    c.course_name,
    MAX(g.marks_obtained) AS highest_mark,
    MIN(g.marks_obtained) AS lowest_mark
FROM
    Courses c
    LEFT JOIN Grades g ON c.course_id = g.course_id
GROUP BY
    c.course_id,
    c.course_name;

-- 📈 Calculate total number of students per department
SELECT
    d.department_name,
    COUNT(s.student_id) AS total_students
FROM
    Departments d
    LEFT JOIN Students s ON d.department_id = s.department_id
GROUP BY
    d.department_id,
    d.department_name;