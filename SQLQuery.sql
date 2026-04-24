select * from pizza_sales -- This query retrieves all columns and rows from the pizza_sales table, which contains  information about pizza sales including pizza details, order information, and pricing.

select SUM(total_price) as Total_Revenue from pizza_sales -- This query calculates the total revenue generated from pizza sales by summing the total_price column. 

select sum(total_price) / COUNT(DISTINCT order_id) as avg_order_value
from pizza_sales -- This query calculates the average order value bydividing the total revenue (sum of total_price) by the number of unique orders (count of distinct order_id).

select sum(quantity)as Total_Pizza_sold from pizza_sales -- This query calculates the total number of pizzas sold by summing the quantity column.

select COUNT(DISTINCT order_id) as Total_orders from pizza_sales-- This query counts the number of unique orders by counting distinct order_id values.

select CAST(CAST(sum(quantity)as decimal(10,2)) /
CAST(COUNT(DISTINCT order_id) as decimal(10,2)) as decimal(10,2)) as avg_pizza_per_order
from pizza_sales
-- This query calculates the average number of pizzas per order by dividing the total quantity of pizzas sold by the number of unique orders, and formats the result to two decimal places.

select DATENAME(DW,order_date) as Day_of_week,count(DISTINCT order_id)as Total_orders
from pizza_sales group by DATENAME(DW,order_date)
-- This query retrieves the day of the week for each order date and counts the total number of unique orders for each day,grouping the results by the day of the week.

select DATENAME(MONTH,order_date) as Month,count(DISTINCT order_id)as Total_orders
from pizza_sales
group by DATENAME(MONTH,order_date) 
ORDER by Total_orders DESC
-- This query retrieves the month for each order date and counts the total number of unique orders for each month,grouping the results by month and ordering them in descending order based on total orders.OR ELSE BY DEFAULT ORDER BY Month ASC.

select pizza_category,  sum(total_price) as Total_sales, sum(total_price) * 100 / (select SUM(total_price) from pizza_sales  where MONTH(order_date)= 1)   as Percentage_of_total_revenue
from pizza_sales where MONTH(order_date)= 1
group by pizza_category 
-- This query calculates the total sales and percentage of total revenue for each pizza category in the month of January. It sums the total_price for each pizza category, and then divides it by the total revenue for January to get the percentage, grouping the results by pizza category.

select pizza_size, CAST( sum(total_price)as decimal(10,2)) as Total_sales,cast(sum(total_price) * 100 / (select SUM(total_price) from pizza_sales  where  DATEPART(quarter, order_date) = 1)  as DECIMAL(10,2))  as Percentage_of_total_revenue
from pizza_sales 
WHERE DATEPART(quarter, order_date) = 1
group by pizza_size
order by Percentage_of_total_revenue DESC
-- This query calculates the total sales and percentage of total revenue for each pizza size in the month of January. It sums the total_price for each pizza size, and then divides it by the total revenue for January to get the percentage, grouping the results by pizza size.

 SELECT TOP 5 pizza_name, sum(total_price) as Total_sales FROM pizza_sales
 GROUP BY pizza_name
 ORDER BY Total_sales DESC -- This query retrieves the top 5 best-selling pizzas based on total sales. It sums the total_price for each pizza_name, groups the results by pizza_name, and orders them in descending order of total sales, limiting the output to the top 5 entries.
 
 SELECT TOP 5 pizza_name, sum(total_price) as Total_revenue FROM pizza_sales
 GROUP BY pizza_name
 ORDER BY Total_revenue ASC -- This query retrieves the top 5 least-selling pizzas based on total sales. It sums the total_price for each pizza_name, groups the results by pizza_name, and orders them in ascending order of total sales, limiting the output to the top 5 entries.

 SELECT TOP 5 pizza_name, sum(quantity) as Total_quantity FROM pizza_sales
 GROUP BY pizza_name
 ORDER BY Total_quantity DESC -- This query retrieves the top 5 most popular pizzas based on quantity sold. It sums the quantity for each pizza_name, groups the results by pizza_name, and orders them in descending order of quantity, limiting the output to the top 5 entries.

 SELECT TOP 5 pizza_name, sum(quantity) as Total_quantity FROM pizza_sales
 GROUP BY pizza_name
 ORDER BY Total_quantity asc-- This query retrieves the top 5 least popular pizzas based on quantity sold. It sums the quantity for each pizza_name, groups the results by pizza_name, and orders them in ascending order of quantity, limiting the output to the top 5 entries.

 SELECT TOP 5 pizza_name, COUNT(DISTINCT order_id) as Total_orders FROM pizza_sales
 GROUP BY pizza_name
 ORDER BY Total_orders asc-- This query retrieves the top 5 least popular pizzas based on the number of unique orders. It counts the distinct order_id for each pizza_name, groups the results by pizza_name, and orders them in ascending order of total orders, limiting the output to the top 5 entries.

 SELECT TOP 5 pizza_name, COUNT(DISTINCT order_id) as Total_orders FROM pizza_sales
 GROUP BY pizza_name
 ORDER BY Total_orders DESC -- This query retrieves the top 5 most popular pizzas based on the number of unique orders. It counts the distinct order_id for each pizza_name, groups the results by pizza_name, and orders them in descending order of total orders, limiting the output to the top 5 entries.

