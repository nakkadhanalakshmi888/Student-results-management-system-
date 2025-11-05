-- TASK 1:
-- Show all Student details.
SELECT * FROM Student;

-- TASK 2:
-- List all Subject that have more than 3 credits.
SELECT * FROM Subject
WHERE Credit>3;

-- TASK 3:
-- Display all marks obtained by the student "Sneha Agarwal".
SELECT * 
FROM Student as s
inner join Marks as m
on s.student_id=m.student_id
where s.name="Sneha Agarwal";

-- TASK 4:
-- List all students who scored more thean 80 in any subjects.
SELECT * 
FROM Student as s
inner join Marks as m
on s.student_id=m.student_id
where marks>80;

-- TASK 5:
-- Find all students in the AIML Branch.
SELECT * 
FROM Student as s
inner join Marks as m
on s.student_id=m.student_id
where Branch="AIML";

-- TASK 6:
-- List students who scored less than 50 in any subject.
SELECT * 
FROM Student as s
inner join Marks as m
on s.student_id=m.student_id
where marks<50;

-- TASK 7:
-- Display marks of all students in descending order
SELECT *
FROM STUDENT AS s
INNER JOIN Marks as m
on s.student_id=m.student_id
order by Marks DESC;

-- TASK 8:
-- Find the average marks obtained in each subject.
SELECT AVG(Marks),Subject_name
FROM Subject as s
INNER JOIN Marks as m
on s.subject_code=m.subject_code
GROUP BY Subject_name;

-- TASK 9:
-- List the highest marks scored in each subject.
SELECT MAX(Marks),subject_name
FROM Subject as s
INNER JOIN Marks as m
on s.subject_code=m.subject_code
GROUP BY Subject_name;

-- TASK 10:
-- List the highest marks scored in each subject.
SELECT MAX(Marks),Name
FROM Student as s
INNER JOIN Marks as m
on s.student_id=m.student_id
GROUP BY Name;

-- TASK 11:
-- Show average marks per student.
SELECT AVG(Marks),Name
FROM Student as s
INNER JOIN Marks as m
on s.student_id=m.student_id
GROUP BY Name;

-- TASK 12:
-- Find branches with more than 1 student.
SELECT Branch, COUNT(*) AS total_students
from student
GROUP BY Branch
having count(*)>1;

-- TASK 13:
-- Display each student's name, subject name, and marks.
SELECT 
 s.name, 
 sb.subject_name, 
 m.marks 
FROM 
marks AS m 
JOIN student AS s 
ON s.student_id = m.student_id 
JOIN subject AS sb 
ON sb.subject_code = m.subject_code;

-- TASK 14:
-- Show subject-wise top scores.
select name, subject_name , marks
from marks as m
join student as s 
on s.student_id=m.student_id
join subject as sb
on sb.subject_code=m.subject_code
where marks=(SELECT MAX(m2.Marks) FROM Marks as m2 
                    WHERE m2.subject_code=m.subject_code);

-- TASK 15:
-- Display each students total marks.
SELECT Name,SUM(Marks)
from student as s
join marks as m
on s.student_id=m.student_id
GROUP BY Name;

-- TASK 16:
-- Create a view that shows student name, subject name, and status:

-- "Pass" if marks ≥ 50

-- "Fail" otherwise	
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

-- TASK 17:
-- Show how many subjects each student attempted.
SELECT NAME,COUNT(Subject_code) as Subject_attempted
from marks as m
join student as s
on s.student_id=m.student_id
group by Name;