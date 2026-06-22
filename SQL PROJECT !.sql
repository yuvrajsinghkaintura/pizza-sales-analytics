create database Pizza_DB;
use Pizza_DB;
 
create table pizza_sales(
pizza_id int primary  key,
order_id int not null,
pizza_name_id varchar(50) not null,
quantity int not null,
order_date date not null,
unit_price float not null,
total_price float not null,
pizza_size varchar(50),
pizza_category varchar(50),
pizza_ingredients varchar(255),
pizza_name varchar(59)
);

select * from pizza_sales;

--  Total Revenue 
select sum(total_price) as Total_Revenue from pizza_sales;

-- Avg Order value
select sum(total_price) / count(distinct order_id) as Avg_order_value from pizza_sales;

-- Total Pizza sold
select sum(quantity) as Total_pizza_sold from pizza_sales;

-- Total orders
select count(distinct order_id) as Total_orders from pizza_sales;

-- AVG pizza Per Order
SELECT CAST(CAST(SUM(quantity) AS DECIMAL(10,2)) / 
CAST(COUNT(DISTINCT order_id) AS DECIMAL(10,2)) AS DECIMAL(10,2))
AS Avg_Pizzas_per_order
FROM pizza_sales;

-- Daily Trend for Total Orders
SELECT DAYNAME(STR_TO_DATE(order_date, '%d-%m-%Y')) AS order_day, COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY DAYNAME(STR_TO_DATE(order_date, '%d-%m-%Y'));

-- Hourly Trend for Orders
SELECT HOUR(order_time) as order_hours, COUNT(DISTINCT order_id) as total_orders
FROM pizza_sales
GROUP BY HOUR(order_time)
ORDER BY HOUR(order_time);

-- % of Sales by Pizza Category
SELECT pizza_category, 
       CAST(SUM(total_price) AS DECIMAL(10,2)) as total_revenue,
       CAST(SUM(total_price) * 100 / (SELECT SUM(total_price) FROM pizza_sales) AS DECIMAL(10,2)) AS PCT
FROM pizza_sales
GROUP BY pizza_category;

-- % of Sales by Pizza Size
SELECT pizza_size, 
       CAST(SUM(total_price) AS DECIMAL(10,2)) as total_revenue,
       CAST(SUM(total_price) * 100 / (SELECT SUM(total_price) FROM pizza_sales) AS DECIMAL(10,2)) AS PCT
FROM pizza_sales
GROUP BY pizza_size
ORDER BY pizza_size;

-- Top 5 Best Sellers by Total Pizzas Sold
SELECT pizza_name, SUM(quantity) AS Total_Pizza_Sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Pizza_Sold DESC
LIMIT 5;

-- Bottom 5 Best Sellers by Total Pizzas Sold

SELECT pizza_name, SUM(quantity) AS Total_Pizza_Sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Pizza_Sold ASC
LIMIT 5;

 

 