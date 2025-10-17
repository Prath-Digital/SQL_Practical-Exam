-- 🎨 CASE Expressions - Task 13: Conditional logic
-- 📋 Type: Conditional Logic
-- 🔢 Task No: 13
-- 📝 Task Description: Assign performance levels and categorize attendance records.
-- 🎓 Assign student performance levels
SELECT
    s.name,
    g.marks_obtained,
    CASE
        WHEN g.marks_obtained >= 90 THEN 'Excellent'
        WHEN g.marks_obtained BETWEEN 75
        AND 90 THEN 'Good'
        WHEN g.marks_obtained BETWEEN 50
        AND 75 THEN 'Needs Improvement'
        ELSE 'Needs Improvement'
    END AS performance_level
FROM
    Students s
    JOIN Grades g ON s.student_id = g.student_id;

-- 📊 Categorize attendance records
SELECT
    s.name,
    COUNT(
        CASE
            WHEN a.status = 'Present' THEN 1
        END
    ) * 100.0 / COUNT(*) AS attendance_pct,
    CASE
        WHEN COUNT(
            CASE
                WHEN a.status = 'Present' THEN 1
            END
        ) * 100.0 / COUNT(*) > 80 THEN 'Regular'
        WHEN COUNT(
            CASE
                WHEN a.status = 'Present' THEN 1
            END
        ) * 100.0 / COUNT(*) BETWEEN 50
        AND 80 THEN 'Irregular'
        ELSE 'Defaulter'
    END AS attendance_category
FROM
    Students s
    JOIN Attendance a ON s.student_id = a.student_id
    JOIN Enrollments e ON a.student_id = e.student_id
    AND a.course_id = e.course_id
GROUP BY
    s.student_id,
    s.name;