-- ⏰ Date & Time Functions - Task 10: Working with dates
-- 📋 Type: Date Manipulation
-- 🔢 Task No: 10
-- 📝 Task Description: Extract months, calculate years since admission, and format dates.
-- 📅 Extract month from attendance date
SELECT
    MONTH(attendance_date) AS attendance_month,
    COUNT(*) AS attendance_count
FROM
    Attendance
GROUP BY
    MONTH(attendance_date);

-- 🎂 Calculate years since admission
SELECT
    name,
    DATEDIFF(CURRENT_DATE, admission_date) / 365 AS years_since_admission
FROM
    Students;

-- 📅 Format attendance_date as DD-MM-YYYY
SELECT
    DATE_FORMAT(attendance_date, '%d-%m-%Y') AS formatted_date
FROM
    Attendance;