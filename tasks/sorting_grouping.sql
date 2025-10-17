-- 📊 Sorting & Grouping Data - Task 5: Using ORDER BY and GROUP BY
-- 📋 Type: Data Organization
-- 🔢 Task No: 5
-- 📝 Task Description: Sort and group data for better analysis and reporting.
-- 🔤 List students alphabetically by name
SELECT
    name
FROM
    Students
ORDER BY
    name ASC;

-- 📈 Count number of students enrolled in each department
SELECT
    d.department_name,
    COUNT(s.student_id) AS student_count
FROM
    Departments d
    LEFT JOIN Students s ON d.department_id = s.department_id
GROUP BY
    d.department_id,
    d.department_name;

-- 📉 Show average marks per course
SELECT
    c.course_name,
    AVG(g.marks_obtained) AS avg_marks
FROM
    Courses c
    LEFT JOIN Grades g ON c.course_id = g.course_id
GROUP BY
    c.course_id,
    c.course_name;