USE master;
GO
DROP DATABASE IF EXISTS CodeAssess3DB;
GO
CREATE DATABASE CodeAssess3DB;
GO
USE CodeAssess3DB;
GO
CREATE TABLE dbo.learner (
    learner_id  INT           NOT NULL,
    full_name   VARCHAR(40)   NOT NULL,
    email       VARCHAR(60)   NOT NULL,
    city        VARCHAR(20)   NULL,
    plan_name   VARCHAR(10)   NOT NULL,
    fee         DECIMAL(8,2)  NOT NULL,
    coupon      DECIMAL(8,2)  NULL,
    join_date   DATE          NOT NULL
);
INSERT INTO dbo.learners (learner_id, full_name, email, city, plan_name, fee, coupon, join_date)
VALUES (1, '  rohan verma ', 'rohan.verma@gmail.com',   'Pune',    'Pro',     4999.00, 500.00,  '2026-01-10'),
       (2, 'ISHA KAPOOR',    'isha.k@outlook.com',      'Mumbai',  'Basic',   1999.00, NULL,    '2026-02-14'),
       (3, 'Dev Malhotra',   'dev.m@yahoo.com',         NULL,      'Pro',     4999.00, 1000.00, '2026-02-28'),
       (4, 'Tanya Bose',     'tanya.bose@gmail.com',    'Kolkata', 'Basic',   1999.00, 0.00,    '2026-03-05'),
       (5, 'Kunal Shah',     'kunal99@gmail.com',       'Pune',    'Premium', 7999.50, NULL,    '2026-03-21'),
       (6, 'meera joshi',    'meera.joshi@hotmail.com', NULL,      'Basic',   1999.00, 200.00,  '2026-04-02');
SELECT * FROM dbo.learners;

select count(learner_id) as total_learners, count(coupon) as with_coupon
from dbo.learners;

select sum(fee) as total_fee, avg(fee) as avg_fee, min(fee) min_fee, max(fee) max_fee
from dbo.learners;

select count(distinct plan_name) as plans
from dbo.learners;

select plan_name, count(learner_id) as learners, sum(fee) as total_fee
from dbo.learners
group by plan_name
having count(learner_id) >= 2
order by plan_name;

select learner_id, upper(trim(full_name)) as clean_name
FROM dbo.learners;

select learner_id, email, substring(email, 1, CHARINDEX('@', email) -1) as username
from dbo.learners;

select learner_id, substring(email, CHARINDEX('@', email) +1,10) as domain_name
from dbo.learners;

select count(learner_id) as learners, substring(email, CHARINDEX('@', email) +1,10) as domain_name   -- learners
from dbo.learners
group by substring(email, CHARINDEX('@', email) +1,10)
order by domain_name;

select learner_id, format(join_date,'dd-MM-yyyy') as joined_on
from dbo.learners;

select learner_id, join_date, format(DATEADD(day,90,join_date),'dd-MMM-yyyy') as access_till
from dbo.learners;

select learner_id, datediff(day,join_date,'31 December 2026') as days_joined
from dbo.learners
where month(join_date) = 2;

select learner_id, fee, fee*1.8 as fee_with_gst
FROM dbo.learners;

select learner_id, fee, cast(fee/12 as int) as per_month
FROM dbo.learners;

select learner_id, try_convert(date,join_date,105) as joined_on
FROM dbo.learners;

SELECT * FROM dbo.learners;




-- IntelliBI · SQL Code Assessment 3 · SQL Functions
-- Name  : Keranath Ingale
-- Batch : SQL

-- Setup (run once)
USE CodeAssess3DB;
GO

-- Q1
select count(learner_id) as total_learners, count(coupon) as with_coupon
from dbo.learners;

-- Q2
select sum(fee) as total_fee, avg(fee) as avg_fee, min(fee) min_fee, max(fee) max_fee
from dbo.learners;

-- Q3
select count(distinct plan_name) as plans
from dbo.learners;

-- Q4
select plan_name, count(learner_id) as learners, sum(fee) as total_fee
from dbo.learners
group by plan_name
having count(learner_id) >= 2
order by plan_name;

-- Q5
select learner_id, upper(trim(full_name)) as clean_name
FROM dbo.learners;

-- Q6
select learner_id, email, substring(email, 1, CHARINDEX('@', email) -1) as username
from dbo.learners;

-- Q7
select learner_id, substring(email, CHARINDEX('@', email) +1,10) as domain_name
from dbo.learners;

-- Q8
select count(learner_id) as learners, substring(email, CHARINDEX('@', email) +1,10) as domain_name   -- learners
from dbo.learners
group by substring(email, CHARINDEX('@', email) +1,10)
order by domain_name

-- Q9
select learner_id, format(join_date,'dd-MM-yyyy') as joined_on
from dbo.learners;

-- Q10
select learner_id, join_date, format(DATEADD(day,90,join_date),'dd-MMM-yyyy') as access_till
from dbo.learners;

-- Q11
select learner_id, datediff(day,join_date,'31 December 2026') as days_joined
from dbo.learners
where month(join_date) = 2;

-- Q12


-- Q13
select learner_id, fee, cast(fee/12 as int) as per_month
FROM dbo.learners;

-- Q14


-- Q15


-- Q16


-- Q17


-- Q18


-- Q19
