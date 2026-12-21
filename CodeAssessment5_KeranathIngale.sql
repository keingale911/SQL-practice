-- IntelliBI · SQL Code Assessment 5 · SQL Constraints
-- Name  : Keranath Ingale
-- Batch : SQL

-- Setup (run once)
USE CodeAssess5DB;
GO

Create table dbo.rooms (room_no int primary key, room_type varchar(20) not null, rate DECIMAL(8,2) not null);
insert into dbo.rooms values(101, 'Standard', 2500.00),(102, 'Standard', 2500.00),( 201, 'Deluxe', 4000.00),(301, 'Suite', 7500.00);
insert into dbo.rooms values(101, 'Deluxe', 4000.00);

Create table dbo.guests (guest_id int primary key, full_name varchar(40) not null,
						phone varchar(15) not null unique, email varchar(60) unique);

insert into dbo.guests values( 1, 'Asha Nair', '9876500001', 'asha@mail.com'),
								(2, 'Ravi Kumar', '9876500002', null),
								(3, 'Neha Joshi', '9876500003', 'neha@mail.com');

insert into dbo.guests values(4, 'Karan Shah', '9876500002', 'karan@mail.com'); --Msg 2627   Cannot insert duplicate key

alter table dbo.rooms add constraint ck_rooms_rate check(rate>0);

insert into dbo.rooms values(401, 'Standard',0);

Create table dbo.bookings (booking_id int primary key, guest_id int not null references dbo.guests(guest_id),
						   room_no int not null references dbo.rooms(room_no), nights int not null check (nights between 1 and 30),
						   status varchar(15) default 'Confirmed');

insert dbo.bookings (booking_id,guest_id,room_no,nights) values(1, 1, 101, 2), (2, 2, 201, 3), (3, 1, 301, 1);
select * from dbo.bookings;

insert dbo.bookings (booking_id,guest_id,room_no,nights) values(4,3,201, 45); --Msg 547  conflicted with the CHECK constraint

insert dbo.bookings (booking_id,guest_id,room_no,nights) values(5,9,101,2); --Msg 547 conflicted with the FOREIGN KEY constraint

delete from dbo.guests where guest_id=2; --Msg 547 conflicted with the REFERENCE constraint

delete from dbo.rooms where room_no=102;
select * from dbo.rooms;

drop table dbo.guests; --Msg 3726  first have to remove reference of have to delete recordes from child table (dbo.bookings)

Create table dbo.room_services (service_id int primary key, booking_id int references dbo.bookings(booking_id) on delete cascade,
								item varchar(30)not null);
insert into dbo.room_services values (1, 1, 'Breakfast'), (2, 1, 'Laundry'), (3, 2, 'Breakfast');

delete from dbo.bookings where booking_id=1;
select * from dbo.room_services;

drop table dbo.room_services;
drop table dbo.bookings;
drop table dbo.rooms;

select * from dbo.rooms;




-- Q1
Create table dbo.rooms (room_no int primary key, room_type varchar(20) not null, rate DECIMAL(8,2) not null);

-- Q2
insert into dbo.rooms values(101, 'Standard', 2500.00),(102, 'Standard', 2500.00),( 201, 'Deluxe', 4000.00),(301, 'Suite', 7500.00);

-- Q3
insert into dbo.rooms values(101, 'Deluxe', 4000.00); --Msg 2627

-- Q4
Create table dbo.guests (guest_id int primary key, full_name varchar(40) not null,
						phone varchar(15) not null unique, email varchar(60) unique);

-- Q5
insert into dbo.guests values( 1, 'Asha Nair', '9876500001', 'asha@mail.com'),
								(2, 'Ravi Kumar', '9876500002', null),
								(3, 'Neha Joshi', '9876500003', 'neha@mail.com');

-- Q6
insert into dbo.guests values(4, 'Karan Shah', '9876500002', 'karan@mail.com'); --Msg 2627

-- Q7
alter table dbo.rooms add constraint ck_rooms_rate check(rate>0);

-- Q8
insert into dbo.rooms values(401, 'Standard',0); --Msg 547

-- Q9
Create table dbo.bookings (booking_id int primary key, guest_id int not null references dbo.guests(guest_id),
						   room_no int not null references dbo.rooms(room_no), nights int not null check ( nights between 1 and 30),
						   status varchar(15) default 'Confirmed');

-- Q10
insert dbo.bookings (booking_id,guest_id,room_no,nights) values(1, 1, 101, 2), (2, 2, 201, 3), (3, 1, 301, 1);
select * from dbo.bookings;

-- Q11
insert dbo.bookings (booking_id,guest_id,room_no,nights) values(4,3,201, 45); --Msg 547

-- Q12
insert dbo.bookings (booking_id,guest_id,room_no,nights) values(5,9,101,2); --Msg 547

-- Q13
delete from dbo.guests where guest_id=2; --Msg 547

-- Q14
delete from dbo.rooms where room_no=102;
select * from dbo.rooms;

-- Q15
drop table dbo.guests; --Msg 3726  first have to remove reference of have to delete recordes from child table (dbo.bookings)

-- Q16
Create table dbo.room_services (service_id int primary key, booking_id int references dbo.bookings(booking_id) on delete cascade,
								item varchar(30)not null);
insert into dbo.room_services values (1, 1, 'Breakfast'), (2, 1, 'Laundry'), (3, 2, 'Breakfast');

-- Q17
delete from dbo.bookings where booking_id=1;
select * from dbo.room_services;

-- Q18
drop table dbo.room_services;
drop table dbo.bookings;
drop table dbo.rooms;