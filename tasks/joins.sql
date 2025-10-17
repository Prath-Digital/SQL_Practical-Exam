-- 🤝 Joins - Task 8: Implementing INNER, LEFT, RIGHT, FULL OUTER JOIN
-- 📋 Type: Data Joining
-- 🔢 Task No: 8
-- 📝 Task Description: Combine data from multiple tables to retrieve comprehensive information.
-- 🎓 Retrieve student details along with their department using INNER JOIN
SELECT
    s.name,
    d.department_name
FROM
    Students s
    INNER JOIN Departments d ON s.department_id = d.department_id;

-- 🔍 Get a list of students who have not enrolled in any course using LEFT JOIN
SELECT
    s.name
FROM
    Students s
    LEFT JOIN Enrollments e ON s.student_id = e.student_id
WHERE
    e.student_id IS NULL;

-- 📚 List courses that have no faculty assigned using RIGHT JOIN
SELECT
    c.course_name,
    f.name
FROM
    Courses c
    RIGHT JOIN Faculty f ON c.faculty_id = f.faculty_id
WHERE
    c.course_id IS NULL;

-- 👥 Show students without grades using FULL OUTER JOIN (simulated in MySQL with UNION)
SELECT
    s.name,
    g.marks_obtained
FROM
    Students s
    LEFT JOIN Grades g ON s.student_id = g.student_id
WHERE
    g.grade_id IS NULL
UNION
SELECT
    s.name,
    g.marks_obtained
FROM
    Students s
    RIGHT JOIN Grades g ON s.student_id = g.student_id
WHERE
    s.student_id IS NULL;