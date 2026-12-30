use e_com;
show tables;


CREATE TABLE customers (
    Customer_ID        VARCHAR(20),
    Customer_Name      VARCHAR(100),
    Gender             VARCHAR(10),
    Age                INT,
    Age_Group          VARCHAR(20),
    Date_of_Birth      DATE,
    Email              VARCHAR(100),
    Phone              VARCHAR(15),
    City               VARCHAR(50),
    State              VARCHAR(50),
    Pincode            VARCHAR(10),
    Registration_Date  DATE,
    Customer_Tier      VARCHAR(20),
    Total_Orders       INT,
    Total_Spent        DECIMAL(12,2)
);

LOAD DATA LOCAL INFILE 'C:/Users/lenovo/Desktop/project2/customers.csv'
INTO TABLE customers
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;


create table orders(
Order_ID varchar(10),
Customer_ID varchar(10),
Product_ID varchar(10),
Order_Date varchar(100),
Order_Time time,
Delivery_Date varchar(10),
Quantity int,
Unit_Price float,
Order_Value float,
Shipping_Cost float,
Coupon_Code varchar(10),
Coupon_Discount float,
Total_Amount float,
Payment_Mode varchar(10),
Order_Status varchar(10),
Rating int,
Review_Text varchar(20),
City varchar(10),
State varchar(10),
Customer_Age int,
Customer_Age_Group varchar(8) 
);


LOAD DATA LOCAL INFILE 'C:/Users/lenovo/Desktop/project2/orders.csv'
INTO TABLE Orders
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

-- order, quantity, revenue by year
SELECT YEAR(order_date) AS order_year,
	count(order_id) as orders,
    sum(quantity) as qty,
       round(SUM(revenue),2) AS revenue
FROM orders
GROUP BY YEAR(order_date)
ORDER BY order_year;


-- revenue by month
SELECT DATE_FORMAT(order_date, '%b') AS order_month,
count(order_id) as orders,
sum(quantity) as qty,
       round(SUM(revenue),2) AS revenue
FROM orders
GROUP BY MONTH(order_date), DATE_FORMAT(order_date, '%b')
ORDER BY MONTH(order_date);


-- lost of orders, quantity, revenue by year
select year(order_date), 
count(order_id) as orders,
sum(quantity) lost_quantity,
round(sum(revenue),2) lost_revenue from orders where 
order_status in('cancelled','returned')
group by year(order_date) order by year(order_date);


-- lost of orders, quantity, revenue by month
select date_format(order_date,'%b'),
count(order_id) as lost_orders,
sum(quantity) as lost_quantity,
round(sum(revenue),2) as lost_revenue
from orders where order_status in ('cancelled','returned') group by month(order_date),
date_format(order_date, '%b') order by month(order_date);

set autocommit=0;

-- revenue, orders, quantity by state
SELECT state as state,
	count(order_id) as orders,
    sum(quantity) as qty,
       round(SUM(revenue),2) AS revenue
FROM orders
GROUP BY state
ORDER BY orders;


-- revenue, orders, quantity by city
SELECT city as city,
	count(order_id) as orders,
    sum(quantity) as qty,
       round(SUM(revenue),2) AS revenue
FROM orders
GROUP BY city
ORDER BY orders;


-- revenue, orders, quantity by country
SELECT country as country,
	count(order_id) as orders,
    sum(quantity) as qty,
       round(SUM(revenue),2) AS revenue
FROM orders
GROUP BY country
ORDER BY orders;

-- orders, qusntity, revenue by category
select * from customers limit 3;
select p.category as category,count(o.order_id) as orders,sum(o.quantity) as quantity,
round(sum(o.revenue),2) as revenue from products as p right join orders as o on p.product_id=o.product_id
group by p.category order by orders;

use e_com;
-- cancell & return revenue, orders, quantity by state
SELECT state as state,
	count(order_id) as lost_orders,
    sum(quantity) as lost_qty,
       round(SUM(revenue),2) AS lost_revenue
FROM orders
where order_status in ('cancelled','returned')
GROUP BY state
ORDER BY lost_orders;


-- lost revenue, orders, quantity by city
SELECT city as city,
	count(order_id) as lost_orders,
    sum(quantity) as lost_qty,
       round(SUM(revenue),2) AS lost_revenue
FROM orders
GROUP BY city
ORDER BY orders;


-- revenue, orders, quantity by country
SELECT country as country,
order_status,
	count(order_id) as orders,
    sum(quantity) as qty,
       round(SUM(revenue),2) AS revenue
FROM orders
GROUP BY country
ORDER BY orders;

-- lost orders, qusntity, revenue by category
select * from customers limit 3;
select p.category as category,o.order_status as order_status,count(o.order_id) as lost_orders,
sum(o.quantity) as lost_quantity,round(sum(o.revenue),2) as lost_revenue from products as p 
right join orders as o on p.product_id=o.product_id where order_status in ('cancelled','returned')
group by p.category,o.order_status order by lost_orders;


-- revenue & orders by age group
select * from orders;
select customer_age_group as age_group,count(distinct(order_id)) as orders, round(sum(revenue),2) as revenue from orders
group by customer_age_group order by revenue desc;

select * from products;

SELECT CASE
         WHEN p.discount_percent = 0   THEN '0% (no discount)'
         WHEN p.discount_percent <= 10 THEN '1-10%'
         WHEN p.discount_percent <= 20 THEN '11-20%'
         WHEN p.discount_percent <= 30 THEN '21-30%'
         when p.discount_percent <=40 then '31-40%'
         ELSE '40%+'
       END AS discount_bucket,
       COUNT(DISTINCT o.order_id) AS total_orders,
       COUNT(DISTINCT CASE WHEN o.order_status IN ('cancelled','returned')
                           THEN o.order_id END) AS lost_orders,
       ROUND(100 * COUNT(DISTINCT CASE WHEN o.order_status IN ('cancelled','returned')
                                       THEN o.order_id END)
                 / COUNT(DISTINCT o.order_id), 2) AS lost_order_pct,
       SUM(o.quantity) AS total_qty,
       SUM(CASE WHEN o.order_status IN ('cancelled','returned')
                THEN o.quantity ELSE 0 END) AS lost_qty,
       ROUND(100 * SUM(CASE WHEN o.order_status IN ('cancelled','returned')
                            THEN o.quantity ELSE 0 END)
                 / SUM(o.quantity), 2) AS lost_qty_pct
FROM orders AS o left join products as p on p.product_id=o.product_id
GROUP BY discount_bucket
ORDER BY MIN(p.discount_percent);
select * from orders;



-- 1. Cancel/return rate by payment mode
SELECT Payment_Mode, COUNT(*) AS orders,
       ROUND(100 * SUM(Order_Status IN ('Cancelled','Returned')) / COUNT(*), 2) AS lost_rate_pct
FROM orders
GROUP BY Payment_Mode
ORDER BY lost_rate_pct DESC;

-- 2. Delivery time vs rating (delivered orders)
SELECT CASE WHEN DATEDIFF(Delivery_Date, Order_Date) <= 3 THEN '0-3 days'
            WHEN DATEDIFF(Delivery_Date, Order_Date) <= 5 THEN '4-5 days'
            WHEN DATEDIFF(Delivery_Date, Order_Date) <= 7 THEN '6-7 days'
            ELSE '8+ days' END AS delivery_band,
       COUNT(*) AS orders, ROUND(AVG(Rating), 2) AS avg_rating
FROM orders
WHERE Order_Status = 'Delivered' AND Delivery_Date IS NOT NULL
GROUP BY delivery_band
ORDER BY MIN(DATEDIFF(Delivery_Date, Order_Date));

-- 3. Shipping cost as a share of order value, by state
SELECT State, ROUND(AVG(Shipping_Cost), 0) AS avg_shipping,
       ROUND(100 * SUM(Shipping_Cost) / SUM(sale), 2) AS shipping_pct_of_value
FROM orders
GROUP BY State
ORDER BY shipping_pct_of_value DESC;



-- 4. Coupon vs no coupon
SELECT IF(Coupon_Code IS NULL OR Coupon_Code = '', 'No Coupon', 'Coupon') AS coupon_flag,
       COUNT(*) AS orders,
       ROUND(AVG(sale), 0) AS avg_order_value,
       ROUND(AVG(revenue), 0) AS avg_paid,
       ROUND(AVG(Quantity), 2) AS avg_qty,
       ROUND(100 * SUM(Coupon_Discount) / SUM(sale), 2) AS discount_pct,
       ROUND(100 * SUM(Order_Status IN ('Cancelled','Returned')) / COUNT(*), 2) AS lost_rate_pct
FROM orders
GROUP BY coupon_flag;

-- 5. Improved version of your question 5: lost RATE by product discount band
SELECT CASE WHEN p.Discount_Percent <= 10 THEN '0-10%'
            WHEN p.Discount_Percent <= 20 THEN '11-20%'
            WHEN p.Discount_Percent <= 30 THEN '21-30%'
            WHEN p.Discount_Percent <= 40 THEN '31-40%'
            ELSE '41%+' END AS discount_band,
       COUNT(*) AS orders, ROUND(AVG(o.Quantity), 2) AS avg_qty,
       ROUND(100 * SUM(o.Order_Status IN ('Cancelled','Returned')) / COUNT(*), 2) AS lost_rate_pct
FROM orders o JOIN products p ON p.Product_ID = o.Product_ID
GROUP BY discount_band
ORDER BY MIN(p.Discount_Percent);



-- 6. New vs repeat customers and their revenue, by month
WITH first_order AS (
    SELECT Customer_ID, MIN(Order_Date) AS first_date FROM orders GROUP BY Customer_ID
)
SELECT DATE_FORMAT(o.Order_Date, '%Y-%m') AS ym,
       CASE WHEN DATE_FORMAT(o.Order_Date, '%Y-%m') = DATE_FORMAT(f.first_date, '%Y-%m')
            THEN 'New' ELSE 'Repeat' END AS customer_type,
       COUNT(DISTINCT o.Customer_ID) AS customers,
       ROUND(SUM(o.revenue)) AS revenue
FROM orders o JOIN first_order f ON f.Customer_ID = o.Customer_ID
WHERE o.Order_Status NOT IN ('Cancelled','Returned')
GROUP BY ym, customer_type
ORDER BY ym;

-- 7. Tier: customers, delivered revenue, average order, loss rate
SELECT c.Customer_Tier,
       COUNT(DISTINCT c.Customer_ID) AS customers,
       ROUND(SUM(CASE WHEN o.Order_Status = 'Delivered' THEN o.revenue END)) AS delivered_revenue,
       ROUND(AVG(o.revenue)) AS avg_order,
       ROUND(100 * SUM(o.Order_Status IN ('Cancelled','Returned')) / COUNT(*), 2) AS lost_rate_pct
FROM orders o JOIN customers c ON c.Customer_ID = o.Customer_ID
GROUP BY c.Customer_Tier
ORDER BY delivered_revenue DESC;


-- 8. Categories: average rating vs lost rate
SELECT p.Category, ROUND(AVG(o.Rating), 2) AS avg_rating,
       ROUND(100 * SUM(o.Order_Status IN ('Cancelled','Returned')) / COUNT(*), 2) AS lost_rate_pct
FROM orders o JOIN products p ON p.Product_ID = o.Product_ID
GROUP BY p.Category;

-- 9. Stockout risk: fast sellers with few days of stock left
SELECT p.Product_ID, p.Product_Namen, p.Stock_Quantity,
       SUM(o.Quantity) AS units_90d,
       ROUND(p.Stock_Quantity / (SUM(o.Quantity) / 90), 1) AS days_of_stock
FROM orders o JOIN products p ON p.Product_ID = o.Product_ID
WHERE o.Order_Date >= (SELECT MAX(Order_Date) FROM orders) - INTERVAL 90 DAY
  AND o.Order_Status NOT IN ('Cancelled','Returned')
GROUP BY p.Product_ID, p.Product_Namen, p.Stock_Quantity
ORDER BY days_of_stock ASC
LIMIT 20;


-- 10. Month-over-month revenue growth (successful orders)
WITH m AS (
    SELECT DATE_FORMAT(Order_Date, '%Y-%m') AS ym, SUM(revenue) AS revenue
    FROM orders
    WHERE Order_Status NOT IN ('Cancelled','Returned')
    GROUP BY ym
)
SELECT ym, ROUND(revenue) AS revenue,
       ROUND(100 * (revenue - LAG(revenue) OVER (ORDER BY ym)) / LAG(revenue) OVER (ORDER BY ym), 2) AS mom_growth_pct
FROM m;