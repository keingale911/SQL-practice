-- IntelliBI · SQL Code Assessment 7 · Joins and Set Operators
-- Name  : Keranath Ingale
-- Batch : SQL

-- Setup (run once)
USE CodeAssess7DB;
GO

-- Q1
select s.student_name, c.course_title
from dbo.students as s, dbo.courses as c
order by s.student_name, c.course_title;

-- Q2
select s.student_name, c.course_title, e.marks
from dbo.students as s join dbo.enrollments as e
on e.student_id=s.student_id join dbo.courses as c
on c.course_id=e.course_id
where e.marks>=80
order by e.marks desc;

-- Q3
select s.student_name, c.course_title
from dbo.students as s, dbo.courses as c
where s.city='pune' and c.credits = 4;

-- Q4
select s.student_name, c.course_title
from dbo.enrollments as e full join dbo.students as s
on e.student_id=s.student_id left join dbo.courses as c
on c.course_id=e.course_id
order by s.student_name, c.course_id;

-- Q5
select c.course_title
from dbo.enrollments as e right join dbo.courses as c
on c.course_id = e.course_id
where e.course_id is null;

-- Q6
select c.course_title, count(e.student_id) as students
from dbo.courses as c left join dbo.enrollments as e
on e.course_id=c.course_id
group by c.course_title
order by students desc, c.course_title;

-- Q7
select count(*) as combinations
from dbo.enrollments as en cross join dbo.enrollments as e

-- Q8
select s.student_name, m.student_name as mentor_name
from dbo.students as s join dbo.students as m
on m.mentor_id=s.student_id
order by s.student_name;

-- Q9
select s.student_name, ISNULL(m.student_name, 'No mentor') as mentor_name
from dbo.students as s left join dbo.students as m
on m.mentor_id=s.student_id
order by s.student_name;

-- Q10
select s.student_name, c.course_title, e.marks, g.grade
from dbo.students as s left join dbo.enrollments as e 
on s.student_id = e.student_id left join
dbo.courses as c on e.course_id = c.course_id,
dbo.grade_bands as g 
where e.marks between g.min_marks and g.max_marks
order by s.student_name, c.course_title;

-- Q11
select c.course_title, avg(e.marks) as avg_marks
from dbo.enrollments as e left join dbo.courses as c
on c.course_id=e.course_id
group by c.course_title
order by avg_marks desc;

-- Q12
select s.student_name, ISNULL(sum(c.credits), 0) as total_credits
from dbo.students as s left join dbo.enrollments as e
on e.student_id=s.student_id left join dbo.courses as c
on c.course_id=e.course_id
group by s.student_name
order by total_credits desc, s.student_name;

-- Q13


-- Q14


-- Q15


-- Q16


-- Q17


-- ============================================================
-- Feedback for Siddhant Pradhan (question set design and research)
-- What I liked      : 
-- What was new to me : 
-- What could be better: 
-- ============================================================