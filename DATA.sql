


CREATE DATABASE University_db;
USE University_db;

-- TABLES

CREATE TABLE DEPARTMENTS_TABLE (
  Department_ID INT PRIMARY KEY,
  DEPARTMENTS_NAME VARCHAR(32) NOT NULL
);

CREATE TABLE STUDENTS_TABLE (
  Student_ID INT PRIMARY KEY,
  FIRST_NAME VARCHAR(50) NOT NULL,
  LAST_NAME VARCHAR(50) NOT NULL,
  Email VARCHAR(50) NOT NULL,
  Birth_Date DATE,
  Enrollment_Date DATE
);

CREATE TABLE Course_TABLE (
  Course_Id INT PRIMARY KEY,
  Course_Name VARCHAR(90) NOT NULL,
  Department_ID INT NOT NULL,
  Credits INT NOT NULL,
  FOREIGN KEY (Department_ID) REFERENCES DEPARTMENTS_TABLE(Department_ID)
);

CREATE TABLE Instructors_Table (
  Instructor_ID INT AUTO_INCREMENT PRIMARY KEY,
  First_Name VARCHAR(50) NOT NULL,
  LAST_NAME VARCHAR(50) NOT NULL,
  Email VARCHAR(50) NOT NULL,
  Department_ID INT NOT NULL,
  Salary INT,
  FOREIGN KEY (Department_ID) REFERENCES DEPARTMENTS_TABLE(Department_ID)
);

CREATE TABLE ENROLLMENTS_TABLE (
  ENROLLMENTS_ID INT AUTO_INCREMENT PRIMARY KEY,
  Student_ID INT NOT NULL,
  Course_Id INT NOT NULL,
  Enrollment_Date DATE,
  FOREIGN KEY (Student_ID) REFERENCES STUDENTS_TABLE(Student_ID),
  FOREIGN KEY (Course_Id) REFERENCES Course_TABLE(Course_Id)
);

-- DATA

INSERT INTO DEPARTMENTS_TABLE VALUES
(1, 'Computer Science'),
(2, 'Mathematics');

INSERT INTO STUDENTS_TABLE VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2000-01-15', '2022-08-01'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '1999-05-25', '2021-08-01'),
(3, 'Ravi', 'Patel', 'ravi.patel@email.com', '2004-03-10', '2023-08-01'),
(4, 'Amit', 'Shah', 'amit.shah@email.com', '2003-02-11', '2022-08-01'),
(5, 'Neha', 'Mehta', 'neha.mehta@email.com', '2003-04-22', '2022-08-01'),
(6, 'Karan', 'Joshi', 'karan.joshi@email.com', '2003-06-05', '2022-08-01'),
(7, 'Priya', 'Desai', 'priya.desai@email.com', '2003-07-19', '2022-08-01'),
(8, 'Rahul', 'Vyas', 'rahul.vyas@email.com', '2003-09-30', '2022-08-01'),
(9, 'Sneha', 'Trivedi', 'sneha.trivedi@email.com', '2004-01-08', '2022-08-01'),
(10, 'Jay', 'Bhatt', 'jay.bhatt@email.com', '2004-03-14', '2022-08-01'),
(11, 'Pooja', 'Dave', 'pooja.dave@email.com', '2004-05-27', '2022-08-01'),
(12, 'Vivek', 'Raval', 'vivek.raval@email.com', '2004-08-16', '2022-08-01');

INSERT INTO Course_TABLE VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures', 2, 4);

INSERT INTO Instructors_Table VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1, 80000),
(2, 'Bob', 'Lee', 'bob.lee@univ.com', 2, 75000);

INSERT INTO ENROLLMENTS_TABLE VALUES
(1, 1, 101, '2022-08-01'),
(2, 2, 102, '2021-08-01'),
(3, 3, 101, '2023-08-01'),
(4, 3, 102, '2023-08-01'),
(5, 4, 101, '2022-08-01'),
(6, 5, 101, '2022-08-01'),
(7, 6, 101, '2022-08-01'),
(8, 7, 101, '2022-08-01'),
(9, 8, 101, '2022-08-01'),
(10, 9, 101, '2022-08-01'),
(11, 10, 101, '2022-08-01'),
(12, 11, 101, '2022-08-01'),
(13, 12, 101, '2022-08-01');

-- QUERY 1: CRUD on all tables (uses test rows, so real data stays safe)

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

-- QUERY 2:

SELECT * FROM STUDENTS_TABLE
WHERE YEAR(Enrollment_Date) > 2022;

-- QUERY 3:

SELECT c.Course_Id, c.Course_Name
FROM Course_TABLE c
JOIN DEPARTMENTS_TABLE d ON c.Department_ID = d.Department_ID
WHERE d.DEPARTMENTS_NAME = 'Mathematics'
LIMIT 5;

-- QUERY 4: 

SELECT Course_Id, COUNT(*) AS Total_Students
FROM ENROLLMENTS_TABLE
GROUP BY Course_Id
HAVING COUNT(*) > 5;

-- QUERY 5: 
SELECT s.Student_ID, s.FIRST_NAME, s.LAST_NAME
FROM STUDENTS_TABLE s
JOIN ENROLLMENTS_TABLE e ON s.Student_ID = e.Student_ID
JOIN Course_TABLE c ON e.Course_Id = c.Course_Id
WHERE c.Course_Name IN ('Introduction to SQL', 'Data Structures')
GROUP BY s.Student_ID, s.FIRST_NAME, s.LAST_NAME
HAVING COUNT(DISTINCT c.Course_Id) = 2;

-- QUERY 6: 
SELECT DISTINCT s.Student_ID, s.FIRST_NAME, s.LAST_NAME
FROM STUDENTS_TABLE s
JOIN ENROLLMENTS_TABLE e ON s.Student_ID = e.Student_ID
JOIN Course_TABLE c ON e.Course_Id = c.Course_Id
WHERE c.Course_Name IN ('Introduction to SQL', 'Data Structures');

-- QUERY 7: 
SELECT AVG(Credits) AS Average_Credits
FROM Course_TABLE;

-- QUERY 8: 
SELECT MAX(i.Salary) AS Max_Salary
FROM Instructors_Table i
JOIN DEPARTMENTS_TABLE d ON i.Department_ID = d.Department_ID
WHERE d.DEPARTMENTS_NAME = 'Computer Science';

-- QUERY 9: 
SELECT d.DEPARTMENTS_NAME, COUNT(DISTINCT e.Student_ID) AS Total_Students
FROM DEPARTMENTS_TABLE d
LEFT JOIN Course_TABLE c ON d.Department_ID = c.Department_ID
LEFT JOIN ENROLLMENTS_TABLE e ON c.Course_Id = e.Course_Id
GROUP BY d.Department_ID, d.DEPARTMENTS_NAME;

-- QUERY 10: 
SELECT s.FIRST_NAME, s.LAST_NAME, c.Course_Name
FROM STUDENTS_TABLE s
INNER JOIN ENROLLMENTS_TABLE e ON s.Student_ID = e.Student_ID
INNER JOIN Course_TABLE c ON e.Course_Id = c.Course_Id;

-- QUERY 11: 
SELECT s.FIRST_NAME, s.LAST_NAME, c.Course_Name
FROM STUDENTS_TABLE s
LEFT JOIN ENROLLMENTS_TABLE e ON s.Student_ID = e.Student_ID
LEFT JOIN Course_TABLE c ON e.Course_Id = c.Course_Id;

-- QUERY 12: 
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

-- QUERY 13: 
SELECT FIRST_NAME, LAST_NAME, YEAR(Enrollment_Date) AS Enrollment_Year
FROM STUDENTS_TABLE;

-- QUERY 14: 
SELECT CONCAT(First_Name, ' ', LAST_NAME) AS Full_Name
FROM Instructors_Table;

-- QUERY 15: 
SELECT Course_Id, Total_Students,
       SUM(Total_Students) OVER (ORDER BY Course_Id) AS Running_Total
FROM (
  SELECT Course_Id, COUNT(*) AS Total_Students
  FROM ENROLLMENTS_TABLE
  GROUP BY Course_Id
) AS t;

-- QUERY 16: 
SELECT FIRST_NAME, LAST_NAME, Enrollment_Date,
  CASE
    WHEN Enrollment_Date < DATE_SUB(CURDATE(), INTERVAL 4 YEAR) THEN 'Senior'
    ELSE 'Junior'
  END AS Student_Level
FROM STUDENTS_TABLE;