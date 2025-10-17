# 🎓 Student Performance & Attendance Tracker

## 🌟 Overview
A MySQL-based system to manage student records, attendance, course enrollments and grades. Includes sample data and a set of task SQL files demonstrating CRUD, joins, aggregates, window functions and more. 😄📚

## 📚 Table of Contents
- 📌 [Features](#features)
- 🗂️ [Schema & Relationships](#schema-relationships)
- 🖼️ [Screenshots](#screenshots)
- ⚙️ [Installation](#installation)
- ▶️ [Usage](#usage)
- 🗃️ [Files Included](#files-included)
- ✅ [Tests & Validation](#tests-validation)
- 🛠️ [Troubleshooting](#troubleshooting)
- 🤝 [Contributing](#contributing)
- 📜 [License](#license)
- 📫 [Contact](#contact)
- 🧾 [Changelog & Date](#changelog-and-date)

<!-- anchor: features -->
<a id="features"></a>
## ✨ Features
- Manage Students, Faculty, Departments, Courses, Enrollments, Attendance, Grades. 🧑‍🏫👩‍🎓
- Sample data for quick testing. 🎉
- Demonstrations of: CRUD, JOINs, subqueries, aggregates, window functions, CASE expressions, date/time and string functions. ⚙️📊
- Referential integrity with PK/FK relationships. 🔐

<!-- anchor: schema-relationships -->
<a id="schema-relationships"></a>
## 🗂️ Schema & Relationships
- Students (student_id, name, dob, email, department_id)
- Faculty (faculty_id, name, email, department_id)
- Departments (department_id, department_name)
- Courses (course_id, course_name, faculty_id)
- Enrollments (enrollment_id, student_id, course_id)
- Attendance (attendance_id, student_id, course_id, date, status)
- Grades (grade_id, student_id, course_id, marks_obtained)

Key relationships:
- Students.department_id → Departments.department_id
- Faculty.department_id → Departments.department_id
- Courses.faculty_id → Faculty.faculty_id
- Enrollments, Attendance, Grades reference Students and Courses. 🔗

<!-- anchor: screenshots -->
<a id="screenshots"></a>
## 🖼️ Screenshots
### schema.sql output
![Schema Screenshot](screenshots/schema.png)
🏗️ Schema creation output: shows successful creation of tables and foreign-key relationships (Departments → Faculty/Students → Courses → Enrollments/Attendance/Grades).
### joins.sql output
![Joins Screenshot](screenshots/joins.png)
🔗 Joins demo: INNER and LEFT JOIN examples with sample output showing student-course mappings and faculty names.
### aggregate_functions.sql output
![Aggregate Functions Screenshot](screenshots/aggregate_functions.png)
📊 Aggregates: SUM/AVG/COUNT examples (e.g., average marks per course, total enrollments) with result snapshots.
### window_functions.sql output
![Window Functions Screenshot](screenshots/window_functions.png)
🧭 Window functions: ranking and running totals (ROW_NUMBER, RANK, SUM() OVER PARTITION) illustrated with sample output.



<!-- anchor: installation -->
<a id="installation"></a>
## ⚙️ Installation
Prerequisites:
- MySQL 8.x (or compatible)
- MySQL client or MySQL Workbench
- Git (optional)

Quick setup (Windows PowerShell / CMD):
1. Open PowerShell or CMD.
2. Create the database and seed sample data:
   mysql -u <username> -p < tasks\schema.sql
3. Run task files as needed, e.g.:
   mysql -u <username> -p < tasks\joins.sql

Replace `<username>` with your MySQL user. Use `utf8mb4` charset if you encounter encoding issues. 🔧

<!-- anchor: usage -->
<a id="usage"></a>
## ▶️ Usage
- Open files in `tasks/` to run example queries (CRUD, joins, aggregates, window functions, etc.). ▶️
- Use MySQL Workbench or mysql CLI for execution and visual inspection.
- Modify or extend queries to test scenarios and edge cases.

<!-- anchor: files-included -->
<a id="files-included"></a>
## 🗃️ Files Included
- `tasks/schema.sql` — schema + sample data. 🎉
- `tasks/crud_operations.sql` — create/read/update/delete examples. ✍️
- `tasks/joins.sql` — INNER/LEFT/RIGHT/FULL JOIN examples. 🤝
- `tasks/aggregate_functions.sql` — SUM, AVG, COUNT, MAX, MIN. 📏
- `tasks/window_functions.sql` — ranking, running totals, partitions. 📈
- `tasks/subqueries.sql`, `tasks/sql_clauses.sql`, `tasks/sorting_grouping.sql`, `tasks/key_relationships.sql`, `tasks/string_manipulation.sql`, `tasks/date_time_functions.sql`, `tasks/case_expressions.sql` — focused examples. 🧩

<!-- anchor: tests-validation -->
<a id="tests-validation"></a>
## ✅ Tests & Validation
- After schema import, verify foreign keys in `INFORMATION_SCHEMA.REFERENTIAL_CONSTRAINTS`. 🔎
- Run sample aggregate and join queries from `tasks/` to validate logic and results.
- Add unit tests or scripts to validate expected row counts and constraints if required.

<!-- anchor: troubleshooting -->
<a id="troubleshooting"></a>
## 🛠️ Troubleshooting
- "Access denied": verify MySQL user, host, and password. 🔐
- FK import errors: import parent tables first (Departments → Students/Faculty → Courses → Enrollments/Attendance/Grades). ➡️
- Charset issues: set server + client to `utf8mb4`. 🌐

<!-- anchor: contributing -->
<a id="contributing"></a>
## 🤝 Contributing
1. Fork the repo. 🍴
2. Create a branch: git checkout -b feature/your-change
3. Commit and push, then open a PR. ✉️
Include concise PR descriptions and screenshots when applicable.

<!-- anchor: license -->
<a id="license"></a>
## 📜 License
MIT License — see LICENSE.md or add one if missing. 📝

<!-- anchor: contact -->
<a id="contact"></a>
## 📫 Contact
Open issues or PRs on the repository for feedback or questions. For contributor guidelines, add a `CONTRIBUTING.md`. 📬

<!-- anchor: changelog-and-date -->
<a id="changelog-and-date"></a>
## 🧾 Changelog & Date
- 2025-10-17 — README updated: reorganized sections, added screenshots & guidance. 📅