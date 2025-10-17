-- 📈 Window Functions - Task 12: Advanced analytics
-- 📋 Type: Window Analysis
-- 🔢 Task No: 12
-- 📝 Task Description: Rank students, show cumulative attendance, and display running totals.
-- 🥇 Rank students based on marks
SELECT
       s.name,
       g.marks_obtained,
       RANK() OVER (
              ORDER BY
                     g.marks_obtained DESC
       ) AS student_rank
FROM
       Students s
       JOIN Grades g ON s.student_id = g.student_id;

-- 📊 Show cumulative attendance percentage per course
SELECT
       a.course_id,
       a.attendance_date,
       SUM(
              CASE
                     WHEN a.status = 'Present' THEN 1
                     ELSE 0
              END
       ) OVER (
              PARTITION BY a.course_id
              ORDER BY
                     a.attendance_date ROWS BETWEEN UNBOUNDED PRECEDING
                     AND CURRENT ROW
       ) * 100.0 / NULLIF(
              COUNT(*) OVER (
                     PARTITION BY a.course_id
                     ORDER BY
                            a.attendance_date ROWS BETWEEN UNBOUNDED PRECEDING
                            AND CURRENT ROW
              ),
              0
       ) AS cum_attendance_pct
FROM
       Attendance a;

-- 📅 Display running total of students enrolled per month
SELECT
       DATE_FORMAT(e.enrollment_date, '%Y-%m') AS month,
       SUM(COUNT(*)) OVER (
              ORDER BY
                     DATE_FORMAT(e.enrollment_date, '%Y-%m')
       ) AS running_total
FROM
       Enrollments e
GROUP BY
       DATE_FORMAT(e.enrollment_date, '%Y-%m');