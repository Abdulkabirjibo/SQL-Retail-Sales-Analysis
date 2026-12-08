-- ============================================================
-- SQL RETAIL SALES ANALYSIS PROJECT
-- Database: Retail
--1.Date familiarization

select count(distinct transactions_id) from [dbo].[SQL - Retail Sales Analysis]
select * from [dbo].[SQL - Retail Sales Analysis]

-- ============================================================
-- 2. DATA CLEANING
-- ============================================================

-- Check records containing NULL values


select * from [dbo].[SQL - Retail Sales Analysis]
where transactions_id is null
or sale_date is null
or sale_time is null
or customer_id is null
or gender is null
or age is null
or category is null
or price_per_unit is null
or quantiy is null
or cogs is null
or total_sale is null

delete  from [dbo].[SQL - Retail Sales Analysis]
where transactions_id is null
or sale_date is null
or sale_time is null
or customer_id is null
or gender is null
or age is null
or category is null
or price_per_unit is null
or quantiy is null
or cogs is null
or total_sale is null

-- Replace M with Male and F with Female

select distinct gender from [dbo].[SQL - Retail Sales Analysis]

select gender from [dbo].[SQL - Retail Sales Analysis] where gender=  'm'
update  [dbo].[SQL - Retail Sales Analysis] 
set gender='Male' where gender='male'

update  [dbo].[SQL - Retail Sales Analysis] 
set gender='Female' where gender='F'



-                                                                                                                                                                                                                                                                                                                                                                                                                                 

-- ============================================================
-- 3. DATA ANALYSIS & BUSINESS QUESTIONS
-- ============================================================


-- Q1. Retrieve all columns for sales made on November 5, 2022.

select * from [dbo].[SQL - Retail Sales Analysis] 
where sale_date = '2022-11-05'


-- Q2. Retrieve all transactions where the category is
-- Clothing, quantity sold is greater than 10,
-- and the transaction occurred in November 2022.
select * from(select * from [dbo].[SQL - Retail Sales Analysis] where datepart(month, sale_date)='11' and datepart(YEAR, sale_date)='2022')t 
where quantiy>10

select * from [dbo].[SQL - Retail Sales Analysis] where datepart(month, sale_date)='11' and datepart(YEAR, sale_date)='2022' and category='clothing' and quantiy>10

select * from [dbo].[SQL - Retail Sales Analysis] where sale_date like '2022-11-%' and category='clothing' and quantiy>10

select * from [dbo].[SQL - Retail Sales Analysis] where category='clothing' and quantiy<10 order by quantiy desc


-- Q3. Calculate total sales revenue and the total number
-- of transactions for each product category.
select sum(total_sale) as Total_sales_revenue from [dbo].[SQL - Retail Sales Analysis]
select category,sum(total_sale) as Total_sales_revenue, count(*) as orderbycategory from [dbo].[SQL - Retail Sales Analysis] group by category


-- Q4. Find the average age of customers who purchased
-- products from the Beauty category.
select avg(age) as averageage from [dbo].[SQL - Retail Sales Analysis] where category='beauty'


-- Q5. Retrieve all transactions where total sales
-- exceeded 1000.
select * from [dbo].[SQL - Retail Sales Analysis] where total_sale>1000 order by total_sale desc



-- Q6. Calculate the total number of transactions
-- made by each gender in each product category.
select category, gender ,count(*) as categorizedcount from [dbo].[SQL - Retail Sales Analysis] group by category, gender order by count(*) desc





--Q7. Calculate total monthly sales for each year
-- and identify the best-selling month in each year.
select datename(month, sale_date),sum(total_sale) as sumofsales,datename(YEAR, sale_date) as Year from [dbo].[SQL - Retail Sales Analysis] group by datename(month, sale_date),datename(YEAR, sale_date) order by sum(total_sale) desc




-- Q8. Identify the top 5 customers based on
-- their highest total sales.
select top 5 customer_id, sum(total_sale) as sumofsales from [dbo].[SQL - Retail Sales Analysis] group by customer_id order by sum(total_sale) desc

-- Q9. Calculate the number of unique customers
-- who purchased products from each category.
select category,count(distinct customer_id)as countbycategory from [dbo].[SQL - Retail Sales Analysis] group by category

-- Q10. Categorize transactions into Morning, Afternoon,
-- and Evening shifts and count the orders in each shift.
-- Morning: Before 12:00 PM
-- Afternoon: 12:00 PM to before 6:00 PM
-- Evening: 6:00 PM onward--Sales by Time Shift: Analyze transaction counts across Morning, Afternoon, and Evening shifts.
--morning, afternoon, night

select Shift, count(*) as countofshift  from
(select case when sale_time<'12:00:00' then 'Morning'
when sale_time<'18:00:00' then 'Afternoon'
else 'Evening'
end as shift
from [dbo].[SQL - Retail Sales Analysis])t
group by shift
order by countofshift desc


