
SELECT name AS table_name FROM sys.tables ORDER BY name;
--Show student_name and course_title for every enrollment, sorted by student_name, then course_title.

select * from dbo.students;
select * from dbo.enrollments;
select * from dbo.courses;

select s.student_name, c.course_title
from dbo.students as s, dbo.courses as c
order by s.student_name, c.course_title;

--Show student_name, course_title and marks for enrollments with marks of 80 or more, highest marks first.


select s.student_name, c.course_title, e.marks
from dbo.students as s join dbo.enrollments as e
on e.student_id=s.student_id join dbo.courses as c
on c.course_id=e.course_id
where e.marks>=80
order by e.marks desc;

--Show student_name and course_title for students from Pune enrolled in courses worth 4 credits.
select * from dbo.students;
select * from dbo.courses;

select s.student_name, c.course_title
from dbo.students as s, dbo.courses as c
where s.city='pune' and c.credits = 4;

--Show every student_name with the course_id of each enrollment.
--Students with no enrollment must appear with NULL. Sort by student_name, then course_id.

select s.student_name, c.course_title
from dbo.enrollments as e full join dbo.students as s
on e.student_id=s.student_id left join dbo.courses as c
on c.course_id=e.course_id
order by s.student_name, c.course_id;


--Show the course_title of courses with no enrollments.

select c.course_title
from dbo.enrollments as e right join dbo.courses as c
on c.course_id = e.course_id
where e.course_id is null;

--Show every course_title with the number of students enrolled as students,
--including courses with none. Most students first, then course_title.

select c.course_title, count(e.student_id) as students
from dbo.courses as c left join dbo.enrollments as e
on e.course_id=c.course_id
group by c.course_title
order by students desc, c.course_title;

--Without listing the rows, show how many student and course combinations exist, as combinations

select count(*) as combinations
from dbo.enrollments as en cross join dbo.enrollments as e

--Each student's mentor_id is another student.
--Show student_name and the mentor's name as mentor_name, for students who have a mentor. Sort by student_name.

select s.student_name, m.student_name as mentor_name
from dbo.students as s join dbo.students as m
on m.mentor_id=s.student_id
order by s.student_name;

--Same as question 8, but list every student, showing No mentor when there is none.

select s.student_name, ISNULL(m.student_name, 'No mentor') as mentor_name
from dbo.students as s left join dbo.students as m
on m.mentor_id=s.student_id
order by s.student_name;

--Show student_name, course_title, marks and the grade from dbo.grade_bands whose range contains the marks.
--Sort by student_name, then course_title.

select s.student_name, c.course_title, e.marks, g.grade
from dbo.students as s left join dbo.enrollments as e 
on s.student_id = e.student_id left join
dbo.courses as c on e.course_id = c.course_id,
dbo.grade_bands as g 
where e.marks between g.min_marks and g.max_marks
order by s.student_name, c.course_title;

--Show course_title and the average marks as avg_marks for courses that have enrollments, highest average first.

select c.course_title, avg(e.marks) as avg_marks
from dbo.enrollments as e left join dbo.courses as c
on c.course_id=e.course_id
group by c.course_title
order by avg_marks desc;

--Show every student_name with the total credits of their courses as total_credits (0 if none), most credits first, then student_name.

select s.student_name, ISNULL(sum(c.credits), 0) as total_credits
from dbo.students as s left join dbo.enrollments as e
on e.student_id=s.student_id left join dbo.courses as c
on c.course_id=e.course_id
group by s.student_name
order by total_credits desc, s.student_name;