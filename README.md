# 📊 Student Result Management System (SQL Project)

This project is a beginner-friendly SQL mini project built as part of my learning journey in MySQL. It simulates how a student result database is structured and queried in real life.

> 🔰 Project Level: Beginner  
> 🧠 Skills Used: SQL Joins, Aggregates, Subqueries, Views, Group By, Case Statements

---

## 🏗️ Project Structure

Three main tables were created and connected using primary and foreign keys:

1. **Student**
2. **Subject**
3. **Marks**

---

## 🔍 Tasks Performed (17 Real-World Queries)

Here’s a summary of the tasks I wrote SQL for:

| Task No. | Description |
|----------|-------------|
| 1 | Display all students |
| 2 | List all subjects |
| 3 | Show all students and their marks |
| 4 | Display students who scored above 80 |
| 5 | List subjects with code starting with 'CS' |
| 6 | Show students who failed (marks < 50) |
| 7 | Count number of students per branch |
| 8 | Find average marks for each subject |
| 9 | Show maximum marks for each subject |
| 10 | Count students per year |
| 11 | Display student names and their subjects |
| 12 | Show branches with more than 1 student |
| 13 | Display each student's name, subject name, and marks |
| 14 | Show subject-wise top scorer(s) |
| 15 | Display each student’s total marks |
| 16 | Create a view with pass/fail status |
| 17 | Show how many subjects each student attempted |

✅ *All queries were tested on MySQL Workbench.*

---

## 🌟 Sample Query

Here’s an example from **Task 16**: Create a view to show Pass/Fail status based on marks.

```sql
CREATE VIEW result_status AS
SELECT 
  s.name,
  sb.subject_name,
  m.marks,
  CASE
     WHEN m.marks >= 50 THEN 'Pass'
     ELSE 'Fail'
  END AS status
FROM marks m
JOIN student s ON s.student_id = m.student_id
JOIN subject sb ON sb.subject_code = m.subject_code;



## 👩‍💻 Created By
**Sneha Agarwal**

LinkedIn: [www.linkedin.com/in/sneha-ai-ml](https://www.linkedin.com/in/sneha-ai-ml)
