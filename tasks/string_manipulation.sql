-- 🔤 String Manipulation Functions - Task 11: Text processing
-- 📋 Type: String Operations
-- 🔢 Task No: 11
-- 📝 Task Description: Convert case, trim spaces, and replace NULL emails.
-- 🌟 Convert all faculty names to uppercase
SELECT
    UPPER(name) AS faculty_name
FROM
    Faculty;

-- ✂️ Trim unnecessary spaces from student names
SELECT
    TRIM(name) AS trimmed_name
FROM
    Students;

-- 📧 Replace NULL email fields with "Email Not Provided"
SELECT
    COALESCE(email, 'Email Not Provided') AS email
FROM
    Faculty;