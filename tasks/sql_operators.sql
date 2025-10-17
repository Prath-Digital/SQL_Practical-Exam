-- ⚙️ SQL Operators - Task 4: Using AND, OR, and NOT
-- 📋 Type: Query Operators
-- 🔢 Task No: 4
-- 📝 Task Description: Apply logical operators to filter data with complex conditions.
-- 🎓 Retrieve students with attendance below 50% AND are failing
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
    JOIN Grades g ON s.student_id = g.student_id
    JOIN Enrollments e ON a.student_id = e.student_id
    AND a.course_id = e.course_id
GROUP BY
    s.student_id,
    s.name
HAVING
    attendance_pct < 50
    AND g.marks_obtained < 50;

-- 🌟 Find students with score above 90 OR perfect attendance
SELECT
    s.name,
    g.marks_obtained,
    COUNT(
        CASE
            WHEN a.status = 'Present' THEN 1
        END
    ) * 100.0 / COUNT(*) AS attendance_pct
FROM
    Students s
    LEFT JOIN Grades g ON s.student_id = g.student_id
    LEFT JOIN Attendance a ON s.student_id = a.student_id
    LEFT JOIN Enrollments e ON a.student_id = e.student_id
    AND a.course_id = e.course_id
GROUP BY
    s.student_id,
    s.name,
    g.marks_obtained
HAVING
    g.marks_obtained > 90
    OR attendance_pct = 100;

-- 👩‍🏫 List faculty members NOT assigned to any course
SELECT
    f.name
FROM
    Faculty f
    LEFT JOIN Courses c ON f.faculty_id = c.faculty_id
WHERE
    c.faculty_id IS NULL;