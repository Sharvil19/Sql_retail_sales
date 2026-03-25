
select count(*) from retail_sales

select * from retail_sales 
where transactions_id is null
or sale_date is null
or sale_time is null
or customer_id is null
or gender is null
or category is null 
or quantiy is null
or price_per_unit is null
or cogs is null
or total_sale is null


--delete rows
delete from retail_sales
where transactions_id is null
or sale_date is null
or sale_time is null
or customer_id is null
or gender is null
or category is null 
or quantiy is null
or price_per_unit is null
or cogs is null
or total_sale is null

select * from retail_sales where age is null
--update avg age
update  retail_sales 
set age = (select avg(age) from (select * from retail_sales ) as temp )
where age is null

-- total record present 
select count(*) from retail_sales
--total distinct customer 
select  count(distinct customer_id) from retail_sales
-- unique category
select count(distinct category) from retail_sales
--unique category name 
select distinct category from retail_sales

--Data Analysis and business key ans

--Q1. Write a SQL query to retrieve all columns for sale made on '2022-11-05'

select * from retail_sales where  sale_date = '2022-11-05';

--Q2. Write a SQL query to retrieve all transactions where the category is 
--'Clothing' and the quantity sold is more than 4 in the month of Nov-2022:

select * from retail_sales where to_char(sale_date, 'YYYY-MM') = '2022-11' and category ='Clothing' and quantiy > 3 

--Q3. Write a SQL query to calculate the total sales (total_sale) for each category.:

select category ,sum(total_sale)
from retail_sales
group by category;

--Q4.Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.:

select category, round(avg(age),2) as avg_age from retail_sales
where category = 'Beauty'
group by category;

--Q5 Write a SQL query to find all transactions where the total_sale is greater than 1000.:

select * from retail_sales where total_sale > 1000

--Q6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.:

select category,gender , count('transaction_id') as total_transaction
from retail_sales
group by 1, 2;

-- Q7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year:

with cte_1 as (
select  extract(Year from sale_date) as Year,
extract(Month from sale_date) as Month,
avg(total_sale)avg_sales  from retail_sales
group by 1, 2)
--select * from cte_1
, cte_2 as (select *, dense_rank() over(PARTITION BY year  order by avg_sales desc )as rak from cte_1)
--select * from cte_2
select year, month, round(avg_sales::numeric,2) as avg_sale from cte_2 where rak = 1

--Q8.**Write a SQL query to find the top 5 customers based on the highest total sales **:

select customer_id , sum(total_sale) as sum_sales  from retail_sales 
group by customer_id
order by sum(total_sale) desc
limit 5

--Q9 Write a SQL query to find the number of unique customers who purchased items from each category.:

select category ,
count(distinct customer_id) as unique_id
from retail_sales
group by category

--Q 10 Write a SQL query to create each 
--shift and number of orders (Example Morning <12, Afternoon Between 12 & 17, Evening >17):
WITH hourly_sale
AS
(
SELECT *,
    CASE
        WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning'
        WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
    END as shift
FROM retail_sales
)
SELECT 
    shift,
    COUNT(*) as total_orders    
FROM hourly_sale
GROUP BY shift

--project end



