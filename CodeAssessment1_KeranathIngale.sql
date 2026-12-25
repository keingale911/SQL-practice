create database CodeAssess1DB;
use CodeAssess1DB;

drop table if exists dbo.RetailInvoiceDetails;
go
create table dbo.RetailInvoiceDetails (InvoiceNo varchar(10), Description varchar(50),
								   Quantity int, InvoiceDate date,
								   UnitPrice decimal(18,5), CustomerID int,
								   Country varchar(20), Category varchar(20),
								   PaymentMethod varchar(20), SalesChannel varchar(20));

alter table dbo.RetailInvoiceDetails alter column UnitPrice decimal(18,5);

alter table dbo.RetailInvoiceDetails alter column PaymentMethod varchar(20);

select * from dbo.RetailInvoiceDetails;

bulk insert dbo.RetailInvoiceDetails 
from 'C:\Users\Netizens\Downloads\RetailInvoiceDetails.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2);

select * from dbo.RetailInvoiceDetails;

-- 1.
--> a) Retrieve the top 3 highest invoice transactions based on total amount (Quantity × UnitPrice)

select top 3 InvoiceNo, Quantity * UnitPrice as total_amount
from dbo.RetailInvoiceDetails
order by total_amount desc;

--> b) Write a T-SQL query to return all invoice records along with a new column OrderType,
	-- which should display 'Bulk Order' if the quantity is 5 or more, and 'Normal Order' otherwise

select *, case when quantity >= 5 then 'Bulk Order' else 'Normal Order' end as OrderType
from dbo.RetailInvoiceDetails;

--> c) Write a T-SQL query to return all invoice records along with a new column DeliveryDeadline,
	-- which is calculated by adding the respective number of delivery days to the InvoiceDate for each country.

select *,invoicedate,
DATEADD(day, case country when 'United States' then 15 
						  when 'india' then 15 
						  when 'France' then 6 
						  when 'Germany' then 10 
						  when 'United Kingdom' then 7 
						  else 10 end, invoiceDate)
as DeliveryDeadline
from dbo.RetailInvoiceDetails;

--> d) Find customers who have purchased the same product in more than one country. 

--select distinct customerid, Category, country
--from dbo.RetailInvoiceDetails
--group by category
--having count(*) >=2;

--> e) Retrieve all products purchased in France or India that do not belong to the 'Lighting' or 'Gadgets' categories.

select * from dbo.RetailInvoiceDetails
where country in ('France', 'India') and category not in ('Lighting', 'Gadgets');

--> f) Calculate the total monthly sales revenue,
	-- where revenue is calculated as Quantity × UnitPrice for each transaction for the current year.

select isnull(Category, 'Total_Revenue'), month(invoicedate) as in_month, sum(Quantity * unitprice) as revenue
from dbo.RetailInvoiceDetails
group by ROLLUP(Category, invoicedate);

--> g) Calculate the total sales revenue for each country, 
	-- where revenue is computed as Quantity × UnitPrice for every transaction. ------ for every transaction
	-- Do not consider the null values for the country column.

select country, sum(Quantity * UnitPrice) as revenue
from dbo.RetailInvoiceDetails
where country is not null
group by rollup(country);

--> h) Write a T-SQL query to calculate the total sales revenue (Quantity × UnitPrice) 
	-- and number of invoices for each country and sales channel.
	-- Only include those records where the total revenue exceeds 5,000.

select country, saleschannel, count(InvoiceNo) as NoOfInv, sum(Quantity * UnitPrice) as revenue
from dbo.RetailInvoiceDetails
group by rollup(country, saleschannel)
having sum(Quantity * UnitPrice) > 5000;

--> i) Increase UnitPrice by 10% for all 'Lighting' category products sold in India as part of a seasonal price update.
	-- Update the column value.

select * into dbo.RetailInvoiceDetailsCopy from dbo.RetailInvoiceDetails;

update dbo.RetailInvoiceDetails set UnitPrice = (UnitPrice*1.10)
from dbo.RetailInvoiceDetails 
where category = 'Lighting' and country = 'India';

--> j) Remove all records from the RetailInvoiceDetails table where any of the columns contain a NULL value.

delete from dbo.RetailInvoiceDetails
where null in (InvoiceNo, Description, Quantity, InvoiceDate, UnitPrice,
				CustomerID, Country, Category, PaymentMethod, SalesChannel);	--- not working

delete from dbo.RetailInvoiceDetails
where InvoiceNo = NULL or Description = null or
		Quantity = null or InvoiceDate = null or
		UnitPrice = null or	CustomerID = null or
		Country = null or Category = NULL or
		PaymentMethod = null or SalesChannel = null;	---Not working

delete from dbo.RetailInvoiceDetails
where InvoiceNo IS NULL OR Description IS NULL OR
		Quantity IS NULL OR InvoiceDate IS NULL OR
		UnitPrice IS NULL OR CustomerID IS NULL OR
		Country IS NULL OR Category IS NULL OR
		PaymentMethod IS NULL OR SalesChannel IS NULL;

select * from dbo.RetailInvoiceDetails;


