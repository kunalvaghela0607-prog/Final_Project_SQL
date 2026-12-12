```text
██╗   ██╗███╗   ██╗██╗        ██████╗ ██████╗
██║   ██║████╗  ██║██║        ██╔══██╗██╔══██╗
██║   ██║██╔██╗ ██║██║        ██║  ██║██████╔╝
██║   ██║██║╚██╗██║██║        ██║  ██║██╔══██╗
╚██████╔╝██║ ╚████║██║        ██████╔╝██████╔╝
 ╚═════╝ ╚═╝  ╚═══╝╚═╝        ╚═════╝ ╚═════╝

mysql> SELECT status FROM project;
[ OK ]  5 tables connected
[ OK ]  12 students loaded
[ OK ]  16 queries ready to run
```

# 🎓 University Course Management System

> A MySQL database that connects students, courses, instructors, enrollments and departments. Explore it here like a live console: **click any query to run it.**

## 📖 Project Description

This SQL final project manages the academic records of a university. It stores which departments offer which courses, who teaches in each department and which students are enrolled, then answers 16 real questions about that data.

## ✨ Features

- 🔗 5 tables linked with primary and foreign keys
- 🔁 Create, read, update and delete on every table
- 🧠 Joins, subqueries, grouping and aggregate functions
- 📈 Running total with a window function
- 🎖️ Senior or Junior label based on today's date
- 🧪 Sample data included, so the script is ready to test

## 🧩 Database Design

Follow the moving lines from the "one" side to the "many" side.

```mermaid
flowchart LR
    D["🏫 <b>DEPARTMENTS_TABLE</b><br/>Department_ID (PK)<br/>DEPARTMENTS_NAME"]
    C["📚 <b>Course_TABLE</b><br/>Course_Id (PK)<br/>Course_Name<br/>Department_ID (FK)<br/>Credits"]
    I["👨‍🏫 <b>Instructors_Table</b><br/>Instructor_ID (PK)<br/>First_Name, LAST_NAME<br/>Email, Salary<br/>Department_ID (FK)"]
    S["🎓 <b>STUDENTS_TABLE</b><br/>Student_ID (PK)<br/>FIRST_NAME, LAST_NAME<br/>Email, Birth_Date<br/>Enrollment_Date"]
    E["📝 <b>ENROLLMENTS_TABLE</b><br/>ENROLLMENTS_ID (PK)<br/>Student_ID (FK)<br/>Course_Id (FK)<br/>Enrollment_Date"]

    D e1@-->|offers| C
    D e2@-->|employs| I
    C e3@-->|receives| E
    S e4@-->|makes| E

    e1@{ animate: true }
    e2@{ animate: true }
    e3@{ animate: true }
    e4@{ animate: true }
```

## 🧰 Technologies Used

| Technology | Used for |
|---|---|
| 🐬 MySQL 8.0 | Database server |
| 🗃️ SQL | Tables, data and queries |
| 💻 MySQL Command Line / phpMyAdmin | Running the script |
| 🧜 Mermaid | Database design diagram |
| 🐙 Git and GitHub | Version control and submission |

## 🚀 How to Run

📥 **Download:** click **Code**, then **Download ZIP** on this repository, and extract it.

🌐 **phpMyAdmin (XAMPP):** in the XAMPP Control Panel, start Apache and MySQL, then click **Admin** next to MySQL. Click **Import**, choose `university_project.sql`, then click **Import** or **Go**.

> [!WARNING]
> If `University_db` already exists, remove it first with `DROP DATABASE University_db;`. This deletes all of its data.

## 📁 Project Structure

```text
📁 university-course-management/
├── 🗃️ university_project.sql   # tables, data and 16 queries
└── 📄 README.md                # you are here
```

## 💻 Query Console

Each result below is real output from the sample data.

<details>
<summary>🔄 <b>Run query 1:</b> CRUD operations on all tables</summary>

```sql
-- Create
INSERT INTO DEPARTMENTS_TABLE VALUES (99, 'Test Dept');
INSERT INTO STUDENTS_TABLE VALUES (99, 'Test', 'Student', 'test@email.com', '2005-01-01', '2024-08-01');
INSERT INTO Course_TABLE VALUES (999, 'Test Course', 99, 2);
INSERT INTO Instructors_Table VALUES (99, 'Test', 'Teacher', 'teacher@univ.com', 99, 50000);
INSERT INTO ENROLLMENTS_TABLE VALUES (99, 99, 999, '2024-08-01');

-- Read
SELECT * FROM DEPARTMENTS_TABLE;
SELECT * FROM STUDENTS_TABLE;
SELECT * FROM Course_TABLE;
SELECT * FROM Instructors_Table;
SELECT * FROM ENROLLMENTS_TABLE;

-- Update
UPDATE DEPARTMENTS_TABLE SET DEPARTMENTS_NAME = 'Science' WHERE Department_ID = 99;
UPDATE STUDENTS_TABLE SET Email = 'new@email.com' WHERE Student_ID = 99;
UPDATE Course_TABLE SET Credits = 5 WHERE Course_Id = 999;
UPDATE Instructors_Table SET Salary = 55000 WHERE Instructor_ID = 99;
UPDATE ENROLLMENTS_TABLE SET Enrollment_Date = '2025-01-01' WHERE ENROLLMENTS_ID = 99;

-- Delete (child rows first, because of foreign keys)
DELETE FROM ENROLLMENTS_TABLE WHERE ENROLLMENTS_ID = 99;
DELETE FROM Instructors_Table WHERE Instructor_ID = 99;
DELETE FROM Course_TABLE WHERE Course_Id = 999;
DELETE FROM STUDENTS_TABLE WHERE Student_ID = 99;
DELETE FROM DEPARTMENTS_TABLE WHERE Department_ID = 99;
```

```text
Query OK, 1 row affected   (every INSERT, UPDATE and DELETE)
```

</details>
<details>
<summary>📅 <b>Run query 2:</b> Students who enrolled after 2022</summary>

```sql
SELECT * FROM STUDENTS_TABLE
WHERE YEAR(Enrollment_Date) > 2022;
```

```text
+------------+------------+-----------+----------------------+------------+-----------------+
| Student_ID | FIRST_NAME | LAST_NAME | Email                | Birth_Date | Enrollment_Date |
+------------+------------+-----------+----------------------+------------+-----------------+
|          3 | Ravi       | Patel     | ravi.patel@email.com | 2004-03-10 | 2023-08-01      |
+------------+------------+-----------+----------------------+------------+-----------------+
1 row in set
```

</details>
<details>
<summary>📐 <b>Run query 3:</b> Mathematics courses (limit 5)</summary>

```sql
SELECT c.Course_Id, c.Course_Name
FROM Course_TABLE c
JOIN DEPARTMENTS_TABLE d ON c.Department_ID = d.Department_ID
WHERE d.DEPARTMENTS_NAME = 'Mathematics'
LIMIT 5;
```

```text
+-----------+-----------------+
| Course_Id | Course_Name     |
+-----------+-----------------+
|       102 | Data Structures |
+-----------+-----------------+
1 row in set
```

</details>
<details>
<summary>👥 <b>Run query 4:</b> Courses with more than 5 students</summary>

```sql
SELECT Course_Id, COUNT(*) AS Total_Students
FROM ENROLLMENTS_TABLE
GROUP BY Course_Id
HAVING COUNT(*) > 5;
```

```text
+-----------+----------------+
| Course_Id | Total_Students |
+-----------+----------------+
|       101 |             11 |
+-----------+----------------+
1 row in set
```

</details>
<details>
<summary>🤝 <b>Run query 5:</b> Students enrolled in both courses</summary>

```sql
SELECT s.Student_ID, s.FIRST_NAME, s.LAST_NAME
FROM STUDENTS_TABLE s
JOIN ENROLLMENTS_TABLE e ON s.Student_ID = e.Student_ID
JOIN Course_TABLE c ON e.Course_Id = c.Course_Id
WHERE c.Course_Name IN ('Introduction to SQL', 'Data Structures')
GROUP BY s.Student_ID, s.FIRST_NAME, s.LAST_NAME
HAVING COUNT(DISTINCT c.Course_Id) = 2;
```

```text
+------------+------------+-----------+
| Student_ID | FIRST_NAME | LAST_NAME |
+------------+------------+-----------+
|          3 | Ravi       | Patel     |
+------------+------------+-----------+
1 row in set
```

</details>
<details>
<summary>🔀 <b>Run query 6:</b> Students enrolled in either course</summary>

```sql
SELECT DISTINCT s.Student_ID, s.FIRST_NAME, s.LAST_NAME
FROM STUDENTS_TABLE s
JOIN ENROLLMENTS_TABLE e ON s.Student_ID = e.Student_ID
JOIN Course_TABLE c ON e.Course_Id = c.Course_Id
WHERE c.Course_Name IN ('Introduction to SQL', 'Data Structures');
```

```text
+------------+------------+-----------+
| Student_ID | FIRST_NAME | LAST_NAME |
+------------+------------+-----------+
|          1 | John       | Doe       |
|          3 | Ravi       | Patel     |
|          4 | Amit       | Shah      |
+------------+------------+-----------+
12 rows in set (first 3 shown)
```

</details>
<details>
<summary>➗ <b>Run query 7:</b> Average credits of all courses</summary>

```sql
SELECT AVG(Credits) AS Average_Credits
FROM Course_TABLE;
```

```text
+-----------------+
| Average_Credits |
+-----------------+
|          3.5000 |
+-----------------+
1 row in set
```

</details>
<details>
<summary>💰 <b>Run query 8:</b> Highest salary in Computer Science</summary>

```sql
SELECT MAX(i.Salary) AS Max_Salary
FROM Instructors_Table i
JOIN DEPARTMENTS_TABLE d ON i.Department_ID = d.Department_ID
WHERE d.DEPARTMENTS_NAME = 'Computer Science';
```

```text
+------------+
| Max_Salary |
+------------+
|      80000 |
+------------+
1 row in set
```

</details>
<details>
<summary>🏫 <b>Run query 9:</b> Students in each department</summary>

```sql
SELECT d.DEPARTMENTS_NAME, COUNT(DISTINCT e.Student_ID) AS Total_Students
FROM DEPARTMENTS_TABLE d
LEFT JOIN Course_TABLE c ON d.Department_ID = c.Department_ID
LEFT JOIN ENROLLMENTS_TABLE e ON c.Course_Id = e.Course_Id
GROUP BY d.Department_ID, d.DEPARTMENTS_NAME;
```

```text
+------------------+----------------+
| DEPARTMENTS_NAME | Total_Students |
+------------------+----------------+
| Computer Science |             11 |
| Mathematics      |              2 |
+------------------+----------------+
2 rows in set
```

</details>
<details>
<summary>🔗 <b>Run query 10:</b> INNER JOIN: students and courses</summary>

```sql
SELECT s.FIRST_NAME, s.LAST_NAME, c.Course_Name
FROM STUDENTS_TABLE s
INNER JOIN ENROLLMENTS_TABLE e ON s.Student_ID = e.Student_ID
INNER JOIN Course_TABLE c ON e.Course_Id = c.Course_Id;
```

```text
+------------+-----------+---------------------+
| FIRST_NAME | LAST_NAME | Course_Name         |
+------------+-----------+---------------------+
| John       | Doe       | Introduction to SQL |
| Ravi       | Patel     | Introduction to SQL |
| Amit       | Shah      | Introduction to SQL |
+------------+-----------+---------------------+
13 rows in set (first 3 shown)
```

</details>
<details>
<summary>📋 <b>Run query 11:</b> LEFT JOIN: all students, courses if any</summary>

```sql
SELECT s.FIRST_NAME, s.LAST_NAME, c.Course_Name
FROM STUDENTS_TABLE s
LEFT JOIN ENROLLMENTS_TABLE e ON s.Student_ID = e.Student_ID
LEFT JOIN Course_TABLE c ON e.Course_Id = c.Course_Id;
```

```text
+------------+-----------+---------------------+
| FIRST_NAME | LAST_NAME | Course_Name         |
+------------+-----------+---------------------+
| John       | Doe       | Introduction to SQL |
| Jane       | Smith     | Data Structures     |
| Ravi       | Patel     | Introduction to SQL |
+------------+-----------+---------------------+
13 rows in set (first 3 shown)
```

</details>
<details>
<summary>🔍 <b>Run query 12:</b> Subquery: courses with more than 10 students</summary>

```sql
SELECT Student_ID, FIRST_NAME, LAST_NAME
FROM STUDENTS_TABLE
WHERE Student_ID IN (
  SELECT Student_ID FROM ENROLLMENTS_TABLE
  WHERE Course_Id IN (
    SELECT Course_Id FROM ENROLLMENTS_TABLE
    GROUP BY Course_Id
    HAVING COUNT(*) > 10
  )
);
```

```text
+------------+------------+-----------+
| Student_ID | FIRST_NAME | LAST_NAME |
+------------+------------+-----------+
|          1 | John       | Doe       |
|          3 | Ravi       | Patel     |
|          4 | Amit       | Shah      |
+------------+------------+-----------+
11 rows in set (first 3 shown)
```

</details>
<details>
<summary>🗓️ <b>Run query 13:</b> Year of enrollment</summary>

```sql
SELECT FIRST_NAME, LAST_NAME, YEAR(Enrollment_Date) AS Enrollment_Year
FROM STUDENTS_TABLE;
```

```text
+------------+-----------+-----------------+
| FIRST_NAME | LAST_NAME | Enrollment_Year |
+------------+-----------+-----------------+
| John       | Doe       |            2022 |
| Jane       | Smith     |            2021 |
| Ravi       | Patel     |            2023 |
+------------+-----------+-----------------+
12 rows in set (first 3 shown)
```

</details>
<details>
<summary>🔤 <b>Run query 14:</b> Instructor full names</summary>

```sql
SELECT CONCAT(First_Name, ' ', LAST_NAME) AS Full_Name
FROM Instructors_Table;
```

```text
+---------------+
| Full_Name     |
+---------------+
| Alice Johnson |
| Bob Lee       |
+---------------+
2 rows in set
```

</details>
<details>
<summary>📈 <b>Run query 15:</b> Running total of enrollments</summary>

```sql
SELECT Course_Id, Total_Students,
       SUM(Total_Students) OVER (ORDER BY Course_Id) AS Running_Total
FROM (
  SELECT Course_Id, COUNT(*) AS Total_Students
  FROM ENROLLMENTS_TABLE
  GROUP BY Course_Id
) AS t;
```

```text
+-----------+----------------+---------------+
| Course_Id | Total_Students | Running_Total |
+-----------+----------------+---------------+
|       101 |             11 |            11 |
|       102 |              2 |            13 |
+-----------+----------------+---------------+
2 rows in set
```

</details>
<details>
<summary>🎖️ <b>Run query 16:</b> Senior or Junior label</summary>

```sql
SELECT FIRST_NAME, LAST_NAME, Enrollment_Date,
  CASE
    WHEN Enrollment_Date < DATE_SUB(CURDATE(), INTERVAL 4 YEAR) THEN 'Senior'
    ELSE 'Junior'
  END AS Student_Level
FROM STUDENTS_TABLE;
```

```text
+------------+-----------+-----------------+---------------+
| FIRST_NAME | LAST_NAME | Enrollment_Date | Student_Level |
+------------+-----------+-----------------+---------------+
| John       | Doe       | 2022-08-01      | Senior        |
| Jane       | Smith     | 2021-08-01      | Senior        |
| Ravi       | Patel     | 2023-08-01      | Junior        |
+------------+-----------+-----------------+---------------+
12 rows in set (first 3 shown)
```

</details>

## 📝 Assumptions

- A `Salary` column was added to the instructors table, because query 8 needs it.
- Extra sample students were added so that queries 4 and 12 return results.
- "Senior" means the enrollment date is more than 4 years before the current date, so query 16 results change over time. The output shown is from December 2026.

## 👤 Author

```text
mysql> SELECT developer FROM project;

██╗  ██╗██╗   ██╗███╗   ██╗ █████╗ ██╗
██║ ██╔╝██║   ██║████╗  ██║██╔══██╗██║
█████╔╝ ██║   ██║██╔██╗ ██║███████║██║
██╔═██╗ ██║   ██║██║╚██╗██║██╔══██║██║
██║  ██╗╚██████╔╝██║ ╚████║██║  ██║███████╗
╚═╝  ╚═╝ ╚═════╝ ╚═╝  ╚═══╝╚═╝  ╚═╝╚══════╝
██╗   ██╗ █████╗  ██████╗ ██╗  ██╗███████╗██╗      █████╗
██║   ██║██╔══██╗██╔════╝ ██║  ██║██╔════╝██║     ██╔══██╗
██║   ██║███████║██║  ███╗███████║█████╗  ██║     ███████║
╚██╗ ██╔╝██╔══██║██║   ██║██╔══██║██╔══╝  ██║     ██╔══██║
 ╚████╔╝ ██║  ██║╚██████╔╝██║  ██║███████╗███████╗██║  ██║
  ╚═══╝  ╚═╝  ╚═╝ ╚═════╝ ╚═╝  ╚═╝╚══════╝╚══════╝╚═╝  ╚═╝
```

<h3 align="center">⚡ <b>Kunal Vaghela</b> ⚡</h3>
<p align="center"><i>Turning tables into answers, one query at a time.</i></p>

```text
mysql> SELECT * FROM developer\G
   name: Kunal Vaghela
   role: Developer
project: University Course Management System
 skills: SQL, MySQL
1 row in set
```

