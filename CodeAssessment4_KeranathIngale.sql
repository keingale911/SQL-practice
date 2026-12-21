-- IntelliBI · SQL Code Assessment 4 · SQL Operators, Conditions & Filters
-- Name  : Keranath Ingale
-- Batch : SQL

-- Setup (run once)
USE CodeAssess4DB;
GO

select v.model, v.daily_rent, v.daily_rent*7 as weekly_rent
from dbo.vehicles as v;

select v.model, (v.daily_rent*3)+500 as trip_cost
from dbo.vehicles as v;

select v.model, v.seats as _20_seats
from dbo.vehicles as v;----------------------------------------

select v.model, v.seats
from dbo.vehicles as v
where v.seats=7;

select model, city
from dbo.vehicles
where city != 'Pune';

select model, last_service
from dbo.vehicles
where last_service < '1 October 2026';

select model, fuel, city
from dbo.vehicles
where city = 'pune' and fuel = 'petrol';

select model, fuel
from dbo.vehicles
where fuel = 'cng' or fuel = 'ev';

select model, fuel, daily_rent
from dbo.vehicles
where (fuel = 'diesel' or fuel = 'ev') and daily_rent<4000;

select model, brand
from dbo.vehicles
where brand like 'M%';

select model
from dbo.vehicles
where model like '_____';

select model, daily_rent
from dbo.vehicles
where daily_rent between 2000 and 3500;

select rental_id, vehicle_id, rent_date
from dbo.rentals
where rent_date >='01 November 2026' and rent_date < '01 December 2026';

select model, city
from dbo.vehicles
where city in ('Mumbai', 'Delhi');

select model, brand
from dbo.vehicles
where brand not in ('Maruti', 'Tata');

select model, last_service
from dbo.vehicles
where last_service is null;

declare @budget int =2500;

select model, daily_rent
from dbo.vehicles
where daily_rent<=@budget;

select v.model
from dbo.vehicles v
where not exists (select 1 from dbo.rentals r where v.vehicle_id = r.vehicle_id);

select model, city, daily_rent
from dbo.vehicles
where daily_rent > all (select daily_rent from dbo.vehicles where city = 'Pune' and daily_rent is not null);

SELECT * FROM dbo.vehicles;
SELECT * FROM dbo.rentals;

-- Q1
select v.model, v.daily_rent, v.daily_rent*7 as weekly_rent
from dbo.vehicles as v;

-- Q2
select v.model, (v.daily_rent*3)+500 as trip_cost
from dbo.vehicles as v;

-- Q3


-- Q4
select v.model, v.seats
from dbo.vehicles as v
where v.seats=7;

-- Q5
select model, city
from dbo.vehicles
where city != 'Pune';

-- Q6
select model, last_service
from dbo.vehicles
where last_service < '1 October 2026';

-- Q7
select model, fuel, city
from dbo.vehicles
where city = 'pune' and fuel = 'petrol';

-- Q8
select model, fuel
from dbo.vehicles
where fuel = 'cng' or fuel = 'ev';

-- Q9
select model, fuel, daily_rent
from dbo.vehicles
where (fuel = 'diesel' or fuel = 'ev') and daily_rent<4000;

-- Q10
select model, brand
from dbo.vehicles
where brand like 'M%';

-- Q11
select model
from dbo.vehicles
where model like '_____';

-- Q12
select model, daily_rent
from dbo.vehicles
where daily_rent between 2000 and 3500;

-- Q13
select rental_id, vehicle_id, rent_date
from dbo.rentals
where rent_date >='01 November 2026' and rent_date < '01 December 2026';

-- Q14
select model, city
from dbo.vehicles
where city in ('Mumbai', 'Delhi');

-- Q15
select model, brand
from dbo.vehicles
where brand not in ('Maruti', 'Tata');

-- Q16
select model, last_service
from dbo.vehicles
where last_service is null;

-- Q17
declare @budget int =2500;

select model, daily_rent
from dbo.vehicles
where daily_rent<=@budget;

-- Q18
select v.model
from dbo.vehicles v
where not exists (select 1 from dbo.rentals r where v.vehicle_id = r.vehicle_id);

-- Q19
select model, city, daily_rent
from dbo.vehicles
where daily_rent > all (select daily_rent from dbo.vehicles where city = 'Pune' and daily_rent is not null);