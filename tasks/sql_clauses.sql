-- 🎯 SQL Clauses - Task 3: Using WHERE, HAVING, and LIMIT
-- 📋 Type: Query Clauses
-- 🔢 Task No: 3
-- 📝 Task Description: Apply WHERE, HAVING, and LIMIT to filter and limit data retrieval.
-- 🌟 Get students enrolled in the Computer Science Department
SELECT
    s.name
FROM
    Students s
    JOIN Departments d ON s.department_id = d.department_id
WHERE
    d.department_name = 'Computer Science';

-- 🥇 Retrieve top 10 highest-scoring students
SELECT
    s.name,
    g.marks_obtained
FROM
    Students s
    JOIN Grades g ON s.student_id = g.student_id
ORDER BY
    g.marks_obtained DESC
LIMIT
    10;

-- ⚠️ Find students with attendance below 75%
SELECT
    s.name,
    COUNT(
        CASE
            WHEN a.status = 'Present' THEN 1
        END
    ) * 100.0 / COUNT(*) AS attendance_pct
FROM
    Students s
    JOIN Attendance a ON s.student_id = a.student_id
    JOIN Enrollments e ON a.student_id = e.student_id
    AND a.course_id = e.course_id
GROUP BY
    s.student_id,
    s.name
HAVING
    attendance_pct < 75;