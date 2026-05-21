# 🎓 Student Management Database — SQL Task 1

**SQL Data Analysis Internship | Sumerix Global**

---

## 📋 Project Overview

This project builds a **Student Management Database** using MySQL and demonstrates core SQL skills including table creation, data insertion, aggregation, filtering, and updates.

---

## 🗂️ Repository Structure

```
S_G_Task-1/
│
├── student_management.sql   # All SQL code (DDL + DML + Queries)
└── README.md                # Project documentation
```

---

## 🛠️ Database Schema

**Database:** `StudentManagement`  
**Table:** `Students`

| Column        | Type         | Description                  |
|---------------|--------------|------------------------------|
| StudentID     | INT (PK, AI) | Auto-incremented primary key |
| Name          | VARCHAR(50)  | Student full name            |
| Gender        | CHAR(1)      | 'M' for Male, 'F' for Female |
| Age           | INT          | Student age                  |
| Grade         | VARCHAR(2)   | A / B / C                    |
| MathScore     | INT          | Score out of 100             |
| ScienceScore  | INT          | Score out of 100             |
| EnglishScore  | INT          | Score out of 100             |

---

## 📊 SQL Queries & Results

### Q1 — All Student Details
```sql
SELECT * FROM Students;
```
Returns all 12 student records with their scores and grades.

---

### Q2 — Average Score per Subject
```sql
SELECT
    ROUND(AVG(MathScore),    2) AS AvgMath,
    ROUND(AVG(ScienceScore), 2) AS AvgScience,
    ROUND(AVG(EnglishScore), 2) AS AvgEnglish
FROM Students;
```
| AvgMath | AvgScience | AvgEnglish |
|---------|------------|------------|
| 76.25   | 76.67      | 77.67      |

**Insight:** English slightly leads, while Math and Science are close. Overall scores are in the B-range average.

---

### Q3 — Top Performer (Highest Total Score)
```sql
SELECT Name, Grade, (MathScore + ScienceScore + EnglishScore) AS TotalScore
FROM Students ORDER BY TotalScore DESC LIMIT 1;
```
| Name         | Grade | TotalScore |
|--------------|-------|------------|
| Priya Nair   | A     | 279        |

**Insight:** Priya Nair leads with a total of 279/300, scoring above 90 in all three subjects.

---

### Q4 — Count of Students per Grade
```sql
SELECT Grade, COUNT(*) AS StudentCount FROM Students GROUP BY Grade;
```
| Grade | StudentCount |
|-------|--------------|
| A     | 4            |
| B     | 4            |
| C     | 3 → 2*       |

*After the UPDATE in Q7, one student moves from C to B.

**Insight:** Students are fairly distributed across grades, with no extreme skew.

---

### Q5 — Average Score by Gender
```sql
SELECT Gender, ROUND(AVG(MathScore),2) AS AvgMath, ...
FROM Students GROUP BY Gender;
```
| Gender | AvgMath | AvgScience | AvgEnglish | AvgTotal |
|--------|---------|------------|------------|----------|
| Male   | 73.17   | 71.67      | 73.50      | 218.33   |
| Female | 79.50   | 81.67      | 82.00      | 243.17   |

**Insight:** Female students outperform male students on average across all three subjects.

---

### Q6 — Students with MathScore > 80
```sql
SELECT StudentID, Name, Grade, MathScore FROM Students WHERE MathScore > 80;
```
| Name            | Grade | MathScore |
|-----------------|-------|-----------|
| Priya Nair      | A     | 95        |
| Lakshmi Pillai  | A     | 91        |
| Aarav Sharma    | A     | 92        |
| Divya Reddy     | A     | 88        |
| Vikram Rao      | A     | 85        |

**Insight:** All 5 high-math scorers belong to Grade A, confirming strong correlation between Math performance and overall grade.

---

### Q7 — Update a Student's Grade
```sql
UPDATE Students SET Grade = 'B' WHERE Name = 'Karan Patel';
```
Karan Patel's grade is updated from **C → B** after academic improvement.

---

## ✅ Skills Demonstrated

- ✔ Database & table creation (DDL)
- ✔ Data insertion with variety (DML)
- ✔ `SELECT`, `WHERE`, `ORDER BY`
- ✔ `GROUP BY` with aggregation (`AVG`, `COUNT`, `MAX`)
- ✔ `UPDATE` statement
- ✔ Analytical thinking & result interpretation

---

## ▶️ How to Run

1. Open **MySQL Workbench**, **DBeaver**, or any MySQL client.
2. Run `student_management.sql` top to bottom.
3. Alternatively, paste into [DB Fiddle](https://www.db-fiddle.com/) (select MySQL 8) to run in-browser.

---

## 📚 Resources

| Type | Link |
|------|------|
| Video | [SQL Full Course – FreeCodeCamp](https://www.youtube.com/watch?v=HXV3zeQKqGY) |
| Video | [SQL Basics – Programming with Mosh](https://www.youtube.com/watch?v=7S_tz1z_5bA) |
| Docs  | [W3Schools SQL](https://www.w3schools.com/sql/) |
| Docs  | [SQLBolt Interactive](https://sqlbolt.com/) |
| Practice | [LeetCode SQL](https://leetcode.com/problemset/database/) |

---

*Submitted as part of the SQL Data Analysis Internship — Task 1 | Sumerix Global*
