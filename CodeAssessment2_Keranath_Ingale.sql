-- CodeAssessment2_KeranathIngale.sql

/*
-- IntelliBI · SQL Code Assessment 2 · SQL Commands
-- Name  : Keranath
-- Batch : SQL
*/
-- Setup (run once)
USE CodeAssess2DB;
GO

DROP TABLE IF EXISTS dbo.menu_items;
GO
CREATE TABLE dbo.menu_items (item_id   INT  NOT NULL,
							item_name  VARCHAR(40)  NOT NULL,
							category  VARCHAR(20) NOT NULL,
							price  DECIMAL(8,2) NOT NULL);

SELECT COLUMN_NAME, DATA_TYPE
FROM   INFORMATION_SCHEMA.COLUMNS
WHERE  TABLE_NAME = 'menu_items'
ORDER  BY COLUMN_NAME;

ALTER TABLE dbo.menu_items ADD is_veg CHAR NOT NULL;

EXEC sp_rename 'dbo.menu_items.category', 'section', 'COLUMN';

-- BULK INSERT dbo.menu_items FROM 'C:\Users\Netizens\Desktop\Book1.csv.xlsx' WITH (FORMAT ='CSV', FIRSTROW=2);
SELECT * FROM dbo.menu_items;
INSERT INTO dbo.menu_items (item_id, item_name, section, price, is_veg) VALUES (1, 'Masala Chai', 'Beverages', 40.00, 'Y'),
(2, 'Cold Coffee', 'Beverages', 129.00, 'Y'),
(3, 'Veg Puff', 'Snacks', 35.00, 'Y'),
(4, 'Chicken Roll',	'Snacks', 110.00, 'N'),
(5, 'Paneer Sandwich', 'Snacks', 95.00, 'Y'),
(6, 'Brownie', 'Desserts',	140.00, 'Y'),
(7, 'Cheesecake', 'Desserts', 210.00, 'Y');

UPDATE dbo.menu_items SET price = 149.00 WHERE item_name='Cold Coffee';

UPDATE dbo.menu_items SET price = price + 10 WHERE section ='Desserts';

DELETE FROM dbo.menu_items WHERE item_name='Veg Puff';

DROP TABLE IF EXISTS dbo.menu_backup;
SELECT * INTO dbo.menu_backup FROM dbo.menu_items;
SELECT * FROM dbo.menu_backup;

SELECT item_name, price FROM dbo.menu_items ORDER BY price desc;

SELECT section, count(*) as veg_items FROM dbo.menu_items WHERE is_veg='Y' GROUP BY section ORDER BY section;

SELECT section, AVG(price) as avg_price FROM dbo.menu_items GROUP BY section having AVG(price)>100 ORDER BY section;

SELECT section, SUM(price) AS total
FROM   dbo.menu_items
GROUP  BY section
HAVING  SUM(price) > 200
ORDER BY section;

/*
-- Q1 
DROP TABLE IF EXISTS dbo.menu_items;
GO
CREATE TABLE dbo.menu_items (item_id   INT  NOT NULL,
							item_name  VARCHAR(40)  NOT NULL,
							category  VARCHAR(20) NOT NULL,
							price  DECIMAL(8,2) NOT NULL);

-- Q2
ALTER TABLE dbo.menu_items ADD is_veg CHAR NOT NULL;

-- Q3
EXEC sp_rename 'dbo.menu_items.category', 'section', 'COLUMN';

-- Q4
INSERT INTO dbo.menu_items (item_id, item_name, section, price, is_veg) VALUES (1, 'Masala Chai', 'Beverages', 40.00, 'Y'),
(2, 'Cold Coffee', 'Beverages', 129.00, 'Y'),
(3, 'Veg Puff', 'Snacks', 35.00, 'Y'),
(4, 'Chicken Roll',	'Snacks', 110.00, 'N'),
(5, 'Paneer Sandwich', 'Snacks', 95.00, 'Y'),
(6, 'Brownie', 'Desserts',	140.00, 'Y'),
(7, 'Cheesecake', 'Desserts', 210.00, 'Y');

-- Q5
UPDATE dbo.menu_items SET price = 149.00 WHERE item_name='Cold Coffee';

-- Q6
UPDATE dbo.menu_items SET price = price + 10 WHERE section ='Desserts';

-- Q7
DELETE FROM dbo.menu_items WHERE item_name='Veg Puff';

-- Q8
DROP TABLE IF EXISTS dbo.menu_backup;
SELECT * INTO dbo.menu_backup FROM dbo.menu_items;
SELECT * FROM dbo.menu_backup;

-- Q9
SELECT item_name, price 
FROM dbo.menu_items 
ORDER BY price desc;

-- Q10
SELECT section, count(*) as veg_items 
FROM dbo.menu_items 
WHERE is_veg='Y' 
GROUP BY section 
ORDER BY section;

-- Q11
SELECT section, AVG(price) as avg_price 
FROM dbo.menu_items 
GROUP BY section 
having AVG(price)>100 
ORDER BY section;

-- Q12
SELECT section, SUM(price) AS total
FROM   dbo.menu_items
GROUP  BY section
HAVING  SUM(price) > 200
ORDER BY section;

-- Q13


-- Q14


-- Q15


-- Q16


-- Q17


-- Q18


*/

USE master;
GO
DROP DATABASE IF EXISTS CodeAssess2DB;
GO
CREATE DATABASE CodeAssess2DB;
GO
USE CodeAssess2DB;
GO