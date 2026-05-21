-- ============================================================
--  Student Management Database
--  SQL Data Analysis Internship - Task 1
--  Sumerix Global
-- ============================================================

-- 1. CREATE DATABASE
CREATE DATABASE IF NOT EXISTS StudentManagement;
USE StudentManagement;

-- ============================================================
-- 2. CREATE TABLE
-- ============================================================
CREATE TABLE IF NOT EXISTS Students (
    StudentID   INT PRIMARY KEY AUTO_INCREMENT,
    Name        VARCHAR(50),
    Gender      CHAR(1),          -- 'M' or 'F'
    Age         INT,
    Grade       VARCHAR(2),       -- e.g. 'A', 'B', 'C'
    MathScore   INT,
    ScienceScore INT,
    EnglishScore INT
);

-- ============================================================
-- 3. INSERT DATA (12 records with variety)
-- ============================================================
INSERT INTO Students (Name, Gender, Age, Grade, MathScore, ScienceScore, EnglishScore)
VALUES
    ('Aarav Sharma',    'M', 16, 'A',  92, 88, 85),
    ('Priya Nair',      'F', 15, 'A',  95, 91, 93),
    ('Rohan Mehta',     'M', 17, 'B',  74, 69, 78),
    ('Sneha Iyer',      'F', 16, 'B',  78, 82, 80),
    ('Karan Patel',     'M', 18, 'C',  55, 60, 58),
    ('Divya Reddy',     'F', 15, 'A',  88, 94, 90),
    ('Arjun Singh',     'M', 17, 'C',  62, 57, 65),
    ('Ananya Gupta',    'F', 16, 'B',  75, 79, 72),
    ('Vikram Rao',      'M', 18, 'A',  85, 83, 87),
    ('Meera Krishnan',  'F', 15, 'C',  50, 55, 62),
    ('Siddharth Joshi', 'M', 17, 'B',  70, 73, 68),
    ('Lakshmi Pillai',  'F', 16, 'A',  91, 89, 94);

-- ============================================================
-- 4. SQL QUERIES
-- ============================================================

-- Q1: Show all student details
SELECT * FROM Students;

-- Q2: Average score in each subject
SELECT
    ROUND(AVG(MathScore),    2) AS AvgMath,
    ROUND(AVG(ScienceScore), 2) AS AvgScience,
    ROUND(AVG(EnglishScore), 2) AS AvgEnglish
FROM Students;

-- Q3: Top performer — student with highest total score
SELECT
    Name,
    Grade,
    (MathScore + ScienceScore + EnglishScore) AS TotalScore
FROM Students
ORDER BY TotalScore DESC
LIMIT 1;

-- Q4: Count students per grade
SELECT
    Grade,
    COUNT(*) AS StudentCount
FROM Students
GROUP BY Grade
ORDER BY Grade;

-- Q5: Average score by gender
SELECT
    CASE Gender WHEN 'M' THEN 'Male' ELSE 'Female' END AS Gender,
    ROUND(AVG(MathScore),    2) AS AvgMath,
    ROUND(AVG(ScienceScore), 2) AS AvgScience,
    ROUND(AVG(EnglishScore), 2) AS AvgEnglish,
    ROUND(AVG(MathScore + ScienceScore + EnglishScore), 2) AS AvgTotal
FROM Students
GROUP BY Gender;

-- Q6: Students with MathScore > 80
SELECT
    StudentID,
    Name,
    Grade,
    MathScore
FROM Students
WHERE MathScore > 80
ORDER BY MathScore DESC;

-- Q7: Update a student's grade
--   (Promoting Karan Patel from C → B after improvement)
UPDATE Students
SET Grade = 'B'
WHERE Name = 'Karan Patel';

-- Verify the update
SELECT StudentID, Name, Grade FROM Students WHERE Name = 'Karan Patel';
