show databases;
create database salesdata;
use salesdata;

CREATE TABLE sales ( 
Order_ID INT,
Order_Date DATE,
Customer_Name VARCHAR(100),
Region VARCHAR(50),
Product VARCHAR(100),
Category VARCHAR(100),
Quantity INT,
Unit_Price DECIMAL(10,2),
Sales DECIMAL(10,2),
Profit DECIMAL(10,2)
)
insert into sales values
(1052,'2025-02-21','Kiran','West','Monitor','Electronics',3,12000,36000.00,6238.77),
(1034,'2025-02-03','Pooja','East','Printer','Electronics',9,8000,72000.00,5940.11),
(1051,'2025-02-20','Suresh','North','Printer','Electronics',3,8000,24000.00,5719.09);

select*from sales;

select*from sales
where region ='east';
select*from sales 
where  unit_price >15000; 

select*from sales
order by unit_price  desc ;


SELECT region,
       SUM(quantity) AS total_quantity
FROM sales
GROUP BY region;

ALTER TABLE sales
CHANGE COLUMN unit_price price DECIMAL(10,2);

select*from sales;

SELECT MAX(price) AS highest_price
FROM sales;

select min(price) as lowest_price
from sales;

select count(*) as total_orders
from sales;
SELECT *
FROM sales
WHERE Customer_Name LIKE 'P%';

select region,sum(sales) as total_sales
from sales
group by region
order by total_sales desc;
select category,sum(profit) as total_profit
from sales
group by category
order by total_profit desc;

