-- 🕵️‍♂️ Subqueries - Task 9: Nested queries for advanced filtering
-- 📋 Type: Subquery
-- 🔢 Task No: 9
-- 📝 Task Description: Use subqueries to find students with marks above average, courses by experienced faculty, and students missing many classes.
-- 🎓 Find students with marks above the average score
SELECT
    s.name,
    g.marks_obtained
FROM
    Students s
    JOIN Grades g ON s.student_id = g.student_id
WHERE
    g.marks_obtained > (
        SELECT
            AVG(marks_obtained)
        FROM
            Grades
    );

-- 📚 Retrieve courses taught by faculty with at least 5 years of experience
SELECT
    c.course_name
FROM
    Courses c
WHERE
    c.faculty_id IN (
        SELECT
            f.faculty_id
        FROM
            Faculty f
        WHERE
            DATEDIFF(CURRENT_DATE, '2020-01-01') / 365 >= 5 -- Assuming join date as 2020-01-01
    );

-- ⚠️ Identify students who have missed more than 10 classes
SELECT
    s.name,
    COUNT(
        CASE
            WHEN a.status = 'Absent' THEN 1
        END
    ) AS absent_count
FROM
    Students s
    JOIN Attendance a ON s.student_id = a.student_id
GROUP BY
    s.student_id,
    s.name
HAVING
    COUNT(
        CASE
            WHEN a.status = 'Absent' THEN 1
        END
    ) > 10;