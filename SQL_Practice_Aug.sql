-- CREATE DATABASE sql_practice;
USE sql_practice;

-- CREATE TABLE orders (
--     Order_ID INT PRIMARY KEY,
--     Customer_Name VARCHAR(50),
--     Category VARCHAR(30),
--     Product VARCHAR(50),
--     Quantity INT,
--     Unit_Price DECIMAL(10,2),
--     Discount DECIMAL(5,2),
--     Order_Date DATE,
--     Region VARCHAR(20),
--     Customer_Type VARCHAR(20),
--     Rating DECIMAL(3,1),
--     Profit DECIMAL(10,2)
-- );

-- INSERT INTO orders VALUES
-- (1,  'Ali Khan',    'Electronics', 'Laptop',       1, 80000,  5, '2026-01-05', 'North', 'New',      4.5,  9000),
-- (2,  'Sara Ahmed',  'Clothing',    'Jacket',       2,  5000, 10, '2026-01-07', 'South', 'Returning', 4.0,  1800),
-- (3,  'Hamza Ali',   'Electronics', 'Headphones',   3,  7000,  0, '2026-01-10', 'North', 'New',      4.8,  3500),
-- (4,  'Ayesha Noor', 'Furniture',   'Chair',        4,  6000, 15, '2026-01-12', 'East',  'Returning', 3.5,  2200),
-- (5,  'Bilal Shah',  'Clothing',    'Shoes',        1,  9000,  5, '2026-01-15', 'West',  'New',      NULL,  1700),
-- (6,  'Sara Ahmed',  'Electronics', 'Tablet',       1, 35000, 10, '2026-01-18', 'South', 'Returning', 4.2,  5000),
-- (7,  'Ali Khan',    'Furniture',   'Table',        1, 15000,  0, '2026-01-20', 'North', 'Returning', 4.7,  3000),
-- (8,  'Hina Malik',  'Clothing',    'T-Shirt',      5,  2500,  5, '2026-01-22', 'East',  'New',      4.1,  2800),
-- (9,  'Usman Raza',  'Electronics', 'Mouse',        4,  2000,  0, '2026-01-25', 'West',  'New',      NULL,  1600),
-- (10, 'Ayesha Noor', 'Furniture',   'Sofa',         1, 45000, 20, '2026-02-02', 'East',  'Returning', 4.9,  7500),
-- (11, 'Hamza Ali',   'Electronics', 'Keyboard',     2,  3500,  5, '2026-02-05', 'North', 'Returning', 4.3,  1900),
-- (12, 'Hina Malik',  'Clothing',    'Jeans',        2,  6000, 10, '2026-02-08', 'East',  'Returning', 3.9,  2100),
-- (13, 'Usman Raza',  'Furniture',   'Desk',         1, 22000,  5, '2026-02-12', 'West',  'Returning', NULL,  4200),
-- (14, 'Bilal Shah',  'Electronics', 'Monitor',      2, 18000, 15, '2026-02-15', 'West', 'New',      4.6,  3800),
-- (15, 'Ali Khan',    'Clothing',    'Hoodie',       2,  4500,  0, '2026-02-20', 'North', 'Returning', 4.4,  2000);

select * from orders;
select Quantity* Unit_Price *(1-Discount/100.0) as sales  from orders order by sales desc;
-- -- | # | Practice                              |
-- | - | ------------------------------------- |
-- | 1 | Find all orders from the North region |
select * from orders where Region = 'North';
-- | 2 | Find orders where Sales > 20,000      |
select Order_ID, (Quantity * Unit_Price * (1 - Discount / 100)) as sales from orders  WHERE Quantity * Unit_Price * (1 - Discount / 100) > 20000;     
-- | 3 | Find all Electronics orders           |
select * from orders where Category = 'Electronics';
-- | 4 | Find orders with Quantity >= 2        |
select * from orders where Quantity >= 2;
-- | 5 | Find the top 5 highest-profit orders  |
select * from orders order by Profit desc limit 5;

-- Level 2 — Text Functions
-- UPPER() LOWER() LENGTH() CONCAT() SUBSTRING() TRIM() REPLACE()
-- 6	Display customer names in uppercase
select Customer_Name, upper(Customer_Name) as names_uppercase from  orders;
-- 7	Display customer names in lowercase
select Customer_Name, lower(Customer_Name) as names_lowercase from  orders;
-- 8	Find customers whose name has more than 8 characters
select Customer_Name, length(Customer_Name) as length_names from orders where  length(Customer_Name) > 8;
-- 9	Create a column like Ali Khan - Laptop
select concat(Customer_Name, ' - ', Product) as new_column  from orders;
-- 10	Extract the first 3 characters of Product
SELECT Product, SUBSTRING(Product, 1, 3) AS first_3_characters FROM orders;
-- 11	Replace spaces in Customer_Name with -
select replace(Customer_Name, ' ', '-') as replaced_names from orders;
-- 12	Find customers whose name starts with A 
select Customer_Name from orders where Customer_Name like 'A%';

-- Level 3 — NULL Functions
-- IS NULL -- IS NOT NULL -- COALESCE() -- IFNULL()
-- 13	Find orders where Rating is NULL
select * from orders where Rating is null;
-- 14	Find orders where Rating is NOT NULL
select * from orders where Rating is not null;
-- 15	Replace NULL ratings with 0
select Rating, coalesce(Rating, 0)  as new_ratings from orders;
-- 16	Replace NULL ratings with the average rating
select Rating, coalesce(Rating, (select avg(Rating) from orders)) as Rating_Filled from orders;
-- 17	Find the average rating ignoring NULLs
select avg(Rating) as avg_ratings from orders where rating is not null;
-- 18	Create a Rating_Status column: NULL = "Not Rated", otherwise "Rated"
select Rating, case when Rating is null then 'Not Rated' else 'Rated' end as rating_Status from orders;

-- Level 4 — Numerical Functions:
-- ROUND() -- CEIL() -- FLOOR() -- ABS() -- MOD()
-- 19	Round Sales to the nearest whole number
select round((Quantity* Unit_Price *(1-Discount/100.0) )) as sales from orders;
-- 20	Find the ceiling of Sales
select ceil((Quantity* Unit_Price *(1-Discount/100.0) )) as sales from orders;
-- 21	Find the floor of Sales
select floor((Quantity* Unit_Price *(1-Discount/100.0) )) as sales from orders;
-- 22	Find the absolute difference between Sales and Profit
select (Quantity* Unit_Price *(1-Discount/100.0)) as sales, Profit, 
abs(Profit - (Quantity * Unit_Price * (1 - Discount / 100.0))) as Difference from orders;
-- 23	Find orders where Quantity is even
select * from orders where mod(Quantity, 2) = 0;
-- 24	Calculate Profit Margin = Profit / Sales × 100
select Profit, (Profit / (Quantity* Unit_Price *(1-Discount/100.0)) * 100.0) as Profit_Margin from orders;
-- 25	Round Profit Margin to 2 decimals
select Profit, round((Profit / (Quantity* Unit_Price *(1-Discount/100.0)) * 100.0),2) as Profit_Margin from orders;

-- Level 5 — Aggregations
-- 26	Find total Sales
select sum(Quantity* Unit_Price *(1-Discount/100.0)) as total_sales from orders;
-- 27	Find total Profit
select sum(Profit) as total_profit from orders;
-- 28	Find average Sales
select avg(Quantity* Unit_Price *(1-Discount/100.0)) as avg_sales from orders;
-- 29	Find total Sales by Category
select Category, sum(Quantity* Unit_Price *(1-Discount/100.0)) as total_sales from orders group by Category;
-- 30	Find total Profit by Region
select Region, sum(Profit) as total_Profit from orders group by Region;
-- 31	Find average Rating by Category
select Category, avg(Rating) as avg_ratings from orders group by Category;
-- 32	Find categories with Sales > 50,000
select Category, sum(Quantity* Unit_Price *(1-Discount/100.0)) as total_sales  from orders group by Category 
having sum(Quantity* Unit_Price *(1-Discount/100.0))  >50000 ;
-- 33	Find the category with the highest Sales
select Category, sum(Quantity* Unit_Price *(1-Discount/100.0)) as total_sales from orders group by Category  order by total_sales desc limit 1;

-- Level 6 — CASE WHEN
-- 34	Categorize Sales as Low, Medium, High
with sales_data  as(
select *, (Quantity* Unit_Price *(1-Discount/100.0)) as sales  from orders) 
select sales, case when sales>30000 then 'High' when sales<10000 then 'Low'  else 'Medium' end as sales_categories from sales_data;
-- 35	Categorize customers as New vs Returning
select Customer_Name, count(*) as order_count, case when count(*) > 1 then 'Returning' else 'New' end as customers_categories from orders group by Customer_Name;
-- 36	Categorize Rating: Poor <3, Average 3–4, Good >4
select Rating, case when Rating > 4 then 'Good' when Rating <3 then 'Poor' else 'Average' end as Rating_status from orders;
-- 37	Create Discount Band: No Discount, Low, High
select Discount, case when Discount> 5 then 'High' when Discount> 0 then 'Low' else 'No Discount' end as  Discount_Band from orders;
-- 38	Create a Profit Status: Profitable vs Loss
select Profit, case when Profit> 0 then 'Profitable' else 'Loss' end as Profit_Status from orders;

-- Level 7 — Subqueries 
-- 39	Find orders with Sales greater than the average Sales
select *, Quantity*Unit_Price*(1-Discount/100.0) as sales from orders where Quantity*Unit_Price*(1-Discount/100.0)  > 
(select avg(Quantity*Unit_Price*(1-Discount/100.0)) as avg_sales from orders);
-- 40	Find the customer who placed the highest-value order
select Customer_Name, Quantity*Unit_Price*(1-Discount/100.0) as sales from orders  order by sales desc limit 1;
-- 41	Find products whose Profit is greater than average Profit
select Product, Profit from orders where Profit > (select avg(Profit) from orders);
-- 42	Find orders belonging to the category with highest total Sales
select * from orders where Category = (
select Category from orders group by Category order by sum(Quantity*Unit_Price*(1-Discount/100.0)) desc limit 1);
-- 43	Find customers whose total Sales is above average customer Sales
with customer_sales as(select Customer_Name, sum(Quantity*Unit_Price*(1-Discount/100.0)) as total_sales from orders group by Customer_Name)
select Customer_Name, total_sales from customer_sales where total_sales > (select avg(total_sales) from customer_sales);

-- Level 8 — Correlated Subqueries 
-- 44	Find orders whose Sales is greater than the average Sales of their category
select * from orders o1 where Quantity*Unit_Price*(1-Discount/100.0) > (select avg(Quantity*Unit_Price*(1-Discount/100.0)) from orders o2 
where o1.Category =o2.Category);
-- 45	Find the highest-Sales order in each category
select Order_ID, Category, Quantity*Unit_Price*(1-Discount/100.0) as sales from orders o1
where Quantity*Unit_Price*(1-Discount/100.0) = (select max(Quantity*Unit_Price*(1-Discount/100.0)) from orders o2 where o1.Category = o2.Category); 
-- 46	Find customers whose order value is greater than their own average order value
select Order_ID, Customer_Name, Quantity*Unit_Price*(1-Discount/100.0) as sales from orders o1 where  Quantity*Unit_Price*(1-Discount/100.0)  >
(select avg(Quantity*Unit_Price*(1-Discount/100.0)) from orders o2 where o1.Customer_Name = o2.Customer_Name );
-- 47	Find products that have higher Profit than the average Profit of their category
select Category,Product, Profit from orders o1 where Profit > (select avg(Profit) from orders o2 where o1.Category = o2.Category );

-- Level 9 — CTEs 
-- 48	Create a CTE calculating Sales for every order
with calculating_Sales as(select * , (Quantity*Unit_Price*(1-Discount/100.0)) AS Sales from orders)
select * from calculating_Sales;
-- 49	Use a CTE to find total Sales by Category
with Sales_by_Category as(select Category, sum((Quantity*Unit_Price*(1-Discount/100.0))) as total_sales from orders group by Category)
select Category, total_sales from Sales_by_Category  order by total_sales desc;
-- 50	Use a CTE to find categories above average Sales
with category_sales as(select Category, sum(Quantity*Unit_Price*(1-Discount/100.0)) as total_sales from orders group by Category )
select Category, total_sales from category_sales  where total_sales > (select avg(total_sales) from category_sales);
-- 51	Use two CTEs to calculate Sales and Profit Margin
with sales_cte as(select Profit, Quantity*Unit_Price*(1-Discount/100.0) as sales from orders),
Profit_Margin as(select sales, Profit, Profit/sales*100.0  as profit_margin from sales_cte)
select sales, profit_margin from Profit_Margin;
-- 52	Use a CTE to find the highest-selling category
with highest_selling_category as(select Category, sum(Quantity*Unit_Price*(1-Discount/100.0)) as total_sales from orders group by Category)
select Category, total_sales from highest_selling_category order by total_sales desc limit 1;
-- 53	Use multiple CTEs to create a customer-level sales summary
with sales_cte as(select Customer_Name, Quantity*Unit_Price*(1-Discount/100.0) as sales from orders),
customer_summary as(select Customer_Name, sum(sales) as total_Sales from sales_cte group by Customer_Name)
select * from customer_summary;

-- Level 10 — Window Functions 
-- ROW_NUMBER() -- RANK() -- DENSE_RANK() -- SUM() OVER() -- AVG() OVER() -- LAG() -- LEAD()
-- 54	Rank orders by Sales
select Order_ID, Quantity*Unit_Price*(1-Discount/100.0) as sales, rank() over(order by Quantity*Unit_Price*(1-Discount/100.0) desc) as rankings 
from orders;
-- 55	Rank products within each Category
select Category, Product, rank() over(partition by Category order by Quantity*Unit_Price*(1-Discount/100.0) desc) as rankings from orders; 
-- 56	Find the highest-selling order in each Category
with ranked_orders as(select Order_ID, Category, Quantity*Unit_Price*(1-Discount/100.0) as sales, 
ROW_NUMBER() over(partition by Category order by Quantity*Unit_Price*(1-Discount/100.0) desc) as rankings from orders) 
select Order_ID, Category, sales, rankings from ranked_orders where rankings = 1 ;
-- 57	Calculate running Sales
select *, sum(Quantity*Unit_Price*(1-Discount/100.0)) over(order by Order_Date, Order_ID) as running_sales from orders;
-- 58	Calculate average Sales by Category without GROUP BY
select Category, avg(Quantity*Unit_Price*(1-Discount/100.0)) over(partition by Category) as category_avg from orders;
-- 59	Compare each order's Sales with the previous order
select Order_ID, Quantity*Unit_Price*(1-Discount/100.0) as sales, 
lag(Quantity*Unit_Price*(1-Discount/100.0) ) over(order by Order_ID) as previous_order from orders;
-- 60	Find the difference between current and previous Sales
select Order_ID, Quantity*Unit_Price*(1-Discount/100.0) as sales, 
lag(Quantity*Unit_Price*(1-Discount/100.0) ) over(order by Order_ID) as previous_order,
Quantity*Unit_Price*(1-Discount/100.0) - lag(Quantity*Unit_Price*(1-Discount/100.0) ) over(order by Order_ID) as sales_difernece from orders; 
-- 61	Find the top 2 orders in each Category
with rankings_2 as(select Order_ID, Category, Quantity*Unit_Price*(1-Discount/100.0) as sales, 
rank() over(partition by Category order by Quantity*Unit_Price*(1-Discount/100.0) desc ) as rankings from orders)
select Order_ID, Category, sales, rankings from rankings_2 where rankings <=2;

--  Level 11 — Dates
-- 62	Extract year from Order_Date
select Order_Date, year(Order_Date) as years from orders;
-- 63	Extract month from Order_Date
select Order_Date, month(Order_Date) as months from orders;
-- 64	Find monthly Sales
select year(Order_Date) as years,month(Order_Date) as months, sum(Quantity*Unit_Price*(1-Discount/100.0)) as total_sales  
from orders group by year(Order_Date), month(Order_Date) order by years, months ;
-- 65	Find Sales by month and category
select year(Order_Date) as years,month(Order_Date) as months, Category, sum(Quantity*Unit_Price*(1-Discount/100.0)) as total_sales  
from orders group by year(Order_Date), month(Order_Date) , Category order by years, months , Category; 
-- 66	Find the first order date
select * from orders order by Order_Date limit 1;
SELECT MIN(Order_Date) AS first_order_date FROM orders;     -- only date  
-- 67	Find the latest order date
select * from orders order by Order_Date  desc limit 1;
SELECT MAX(Order_Date) AS latest_order_date FROM orders;   -- only date  
-- 68	Find orders placed in February
select * from orders where month(Order_Date) = 2 and year(Order_Date) = 2026;
-- 69	Calculate days between each order and the first order
select Order_ID, Order_Date, datediff(Order_Date, (select min(Order_Date) from orders)) as days_from_first_order from orders order by Order_Date;

-- CREATE TABLE customers (
--     Customer_ID INT PRIMARY KEY,
--     Customer_Name VARCHAR(50),
--     Region VARCHAR(20),
--     Customer_Type VARCHAR(20)
-- );

-- INSERT INTO customers VALUES
-- (101, 'Ali Khan', 'North', 'Returning'),
-- (102, 'Sara Ahmed', 'South', 'Returning'),
-- (103, 'Hamza Ali', 'North', 'New'),
-- (104, 'Ayesha Noor', 'East', 'Returning'),
-- (105, 'Bilal Shah', 'West', 'New'),
-- (106, 'Hina Malik', 'East', 'New'),
-- (107, 'Usman Raza', 'West', 'New');

-- CREATE TABLE products (
--     Product_ID INT PRIMARY KEY,
--     Product VARCHAR(50),
--     Category VARCHAR(30),
--     Cost_Price DECIMAL(10,2)
-- );

-- INSERT INTO products VALUES
-- (1, 'Laptop', 'Electronics', 70000),
-- (2, 'Headphones', 'Electronics', 5000),
-- (3, 'Tablet', 'Electronics', 28000),
-- (4, 'Jacket', 'Clothing', 3500),
-- (5, 'Shoes', 'Clothing', 6500),
-- (6, 'T-Shirt', 'Clothing', 1500),
-- (7, 'Chair', 'Furniture', 4000),
-- (8, 'Table', 'Furniture', 11000),
-- (9, 'Sofa', 'Furniture', 35000);

-- ALTER TABLE orders
-- ADD Customer_ID INT,
-- ADD Product_ID INT;

-- ALTER TABLE orders
-- ADD CONSTRAINT fk_orders_customer
-- FOREIGN KEY (Customer_ID)
-- REFERENCES customers(Customer_ID);

-- ALTER TABLE orders
-- ADD CONSTRAINT fk_orders_product
-- FOREIGN KEY (Product_ID)
-- REFERENCES products(Product_ID);

-- SET SQL_SAFE_UPDATES = 0;

-- UPDATE orders
-- SET Customer_ID =
--     CASE Customer_Name
--         WHEN 'Ali Khan' THEN 101
--         WHEN 'Sara Ahmed' THEN 102
--         WHEN 'Hamza Ali' THEN 103
--         WHEN 'Ayesha Noor' THEN 104
--         WHEN 'Bilal Shah' THEN 105
--         WHEN 'Hina Malik' THEN 106
--         WHEN 'Usman Raza' THEN 107
--     END;

-- UPDATE orders
-- SET Product_ID =
--     CASE Product
--         WHEN 'Laptop' THEN 1
--         WHEN 'Headphones' THEN 2
--         WHEN 'Tablet' THEN 3
--         WHEN 'Jacket' THEN 4
--         WHEN 'Shoes' THEN 5
--         WHEN 'T-Shirt' THEN 6
--         WHEN 'Chair' THEN 7
--         WHEN 'Table' THEN 8
--         WHEN 'Sofa' THEN 9
--     END;


-- INSERT INTO products (Product_ID, Product, Category, Cost_Price)
-- VALUES
-- (10, 'Mouse', 'Electronics', 1200),
-- (11, 'Keyboard', 'Electronics', 2200),
-- (12, 'Jeans', 'Clothing', 4000),
-- (13, 'Desk', 'Furniture', 16000),
-- (14, 'Monitor', 'Electronics', 14000),
-- (15, 'Hoodie', 'Clothing', 3000);

-- UPDATE orders
-- SET Product_ID =
--     CASE Product
--         WHEN 'Mouse' THEN 10
--         WHEN 'Keyboard' THEN 11
--         WHEN 'Jeans' THEN 12
--         WHEN 'Desk' THEN 13
--         WHEN 'Monitor' THEN 14
--         WHEN 'Hoodie' THEN 15
--     END
-- WHERE Product_ID IS NULL;

select * from orders;
select * from customers;
select * from products;

-- INSERT INTO customers
-- VALUES (108, 'Mariam Khan', 'South', 'New');

-- INSERT INTO products
-- VALUES (16, 'Smartwatch', 'Electronics', 12000);

-- Questions
-- 70. Join Orders with Customers.
select * from orders o join customers c on o.Customer_ID = c.Customer_ID; 
-- 71. Join Orders with Products.
select * from orders o join products p on o.Product_ID = p.Product_ID;
-- 72. Display:
-- Customer_Name
-- Product
-- Category
-- Sales
select c.Customer_Name, p.Product, p.Category, o.Quantity*o.Unit_Price*(1-o.Discount/100.0) as sales  
from orders o join customers c on  o.Customer_ID = c.Customer_ID 
join products p on o.Product_ID = p.Product_ID;
-- 73. Find total Sales for every customer.
select c.Customer_ID, sum(o.Quantity*o.Unit_Price*(1-o.Discount/100.0)) as total_sales  
from orders o join customers c on  o.Customer_ID = c.Customer_ID group by c.Customer_ID ; 
-- 74. Find total Sales for every product.
select p.Product_ID, sum(o.Quantity*o.Unit_Price*(1-o.Discount/100.0)) as total_sales  
from orders o join products p on o.Product_ID = p.Product_ID group by p.Product_ID;
-- 75. Find total Sales by Region.
select  c.Region, sum(o.Quantity*o.Unit_Price*(1-o.Discount/100.0)) as total_sales  
from orders o join customers c on  o.Customer_ID = c.Customer_ID group by c.Region; 

-- 🔥 LEVEL 14 — JOIN + GROUP BY
-- 76. Find Sales by customer and category.
select c.Customer_Name, p.Category, sum(o.Quantity*o.Unit_Price*(1-o.Discount/100.0)) as total_sales  
from orders o join customers c on  o.Customer_ID = c.Customer_ID 
join products p on o.Product_ID = p.Product_ID group by c.Customer_Name, p.Category;
-- 77. Find the highest-selling customer in each region.
with customer_sales as(select  c.Customer_Name, c.Region, sum(o.Quantity*o.Unit_Price*(1-o.Discount/100.0)) as total_sales  
from orders o join customers c on  o.Customer_ID = c.Customer_ID group by  c.Customer_Name, c.Region ),
ranked_customers as(select Customer_Name, Region, total_sales, rank() over(PARTITION BY Region ORDER BY total_sales DESC) as rankings from customer_sales)
select Customer_Name, Region, total_sales, rankings from ranked_customers where rankings = 1;
-- 78. Find the highest-selling product in each category.
with products_category as(select p.Category, p.Product, sum(o.Quantity*o.Unit_Price*(1-o.Discount/100.0)) as total_sales  
from orders o join products p on o.Product_ID = p.Product_ID group by p.Category, p.Product),
ranked_products as(select Category, Product, total_sales, rank() over(PARTITION BY Category ORDER BY total_sales DESC) as rankings from products_category)
select Category,  Product, total_sales, rankings from ranked_products where rankings = 1;
-- 79. Find average order value for each customer.
select  c.Customer_Name, avg(o.Quantity*o.Unit_Price*(1-o.Discount/100.0)) as avg_sales  
from orders o join customers c on  o.Customer_ID = c.Customer_ID group by c.Customer_Name;
--  if your Order_ID can have multiple rows
select  c.Customer_Name, sum(o.Quantity*o.Unit_Price*(1-o.Discount/100.0))/ COUNT(DISTINCT o.Order_ID) as avg_sales  
from orders o join customers c on  o.Customer_ID = c.Customer_ID group by c.Customer_Name;
-- 80. Find customers who spent more than 20,000.
select c.Customer_Name, sum(o.Quantity*o.Unit_Price*(1-o.Discount/100.0)) as total_sales  
from orders o join customers c on  o.Customer_ID = c.Customer_ID group by c.Customer_Name 
having sum(o.Quantity*o.Unit_Price*(1-o.Discount/100.0)) > 20000;
-- 81. Find categories whose average order value is above the overall average order value.
select p.Category, avg(o.Quantity*o.Unit_Price*(1-o.Discount/100.0)) as avgerage  
from orders o join products p on o.Product_ID = p.Product_ID group by p.Category having avg(o.Quantity*o.Unit_Price*(1-o.Discount/100.0)) > 
(select avg(o.Quantity*o.Unit_Price*(1-o.Discount/100.0)) as overall_average from orders );
-- 82. Find customers who have purchased from more than one category.
select c.Customer_Name, count(distinct p.Category) as customers 
from orders o join customers c on  o.Customer_ID = c.Customer_ID 
join products p on o.Product_ID = p.Product_ID group by c.Customer_Name having count(distinct p.Category) > 1 ;
-- 83. Find customers who have purchased Electronics but never Furniture.
select c.Customer_Name ,    SUM(CASE WHEN p.Category = 'Electronics' THEN 1 ELSE 0 END) AS electronics_purchases
from orders o join customers c on  o.Customer_ID = c.Customer_ID 
join products p on o.Product_ID = p.Product_ID group by c.Customer_Name having sum(case when p.Category = 'Electronics' then 1 else 0 end ) > 0
and sum(case when p.Category = 'Furniture' then 1 else 0 end) = 0;

-- 🔥 LEVEL 15 — LEFT JOIN / Missing Data
-- 84. Find customers who have never placed an order.
select c.Customer_Name from customers c left join orders o  on  o.Customer_ID = c.Customer_ID where o.Customer_ID  is null;
-- 85. Find products that have never been sold.
select p.Product from products p left join orders o on o.Product_ID = p.Product_ID where o.Product_ID is null;
-- 86. Find customers with no rating.
select c.Customer_Name  from customers c left join orders o  on  o.Customer_ID = c.Customer_ID GROUP BY c.Customer_Name
HAVING COUNT(o.Rating) = 0;
-- 87. Find products whose sales are NULL after a LEFT JOIN.
select p.Product from products p left join orders o on o.Product_ID = p.Product_ID where o.Product_ID is null;
-- 88. Show all customers and their total Sales, including customers with zero Sales.
select c.Customer_Name, sum(o.Quantity*o.Unit_Price*(1-o.Discount/100.0)) as total_Sales  from customers c left join orders o  
on  o.Customer_ID = c.Customer_ID group by c.Customer_Name;
-- 89. Replace NULL Sales with 0.
select c.Customer_Name, coalesce(sum(o.Quantity*o.Unit_Price*(1-o.Discount/100.0)), 0) as total_Sales  from customers c left join orders o  
on  o.Customer_ID = c.Customer_ID group by c.Customer_Name;

-- LEVEL 16 — SELF JOIN 
-- CREATE TABLE employees (
--     Employee_ID INT PRIMARY KEY,
--     Employee_Name VARCHAR(50),
--     Manager_ID INT,
--     Department VARCHAR(30),
--     Salary DECIMAL(10,2)
-- );

-- INSERT INTO employees VALUES
-- (1, 'Ahmed', NULL, 'Management', 150000),
-- (2, 'Sara', 1, 'Sales', 90000),
-- (3, 'Ali', 1, 'IT', 100000),
-- (4, 'Hina', 2, 'Sales', 70000),
-- (5, 'Bilal', 3, 'IT', 75000),
-- (6, 'Usman', 3, 'IT', 80000);

select * from employees;
-- 90. Display employee and manager names.
select e1.Employee_Name as employee_name , e2.Employee_Name as manager_name
 from employees e1 join employees e2 on e1.Manager_ID   = e2.Employee_ID;  
-- 91. Find employees earning more than their manager.
select e1.Employee_Name as employee_name from employees e1 join employees e2 on e1.Manager_ID = e2.Employee_ID where e1.Salary > e2.Salary;  
-- 92. Find employees who report directly to Ahmed.
select e1.Employee_Name as employee_name , e2.Employee_Name as manager_name
 from employees e1 join employees e2 on e1.Manager_ID   = e2.Employee_ID where e2.Employee_Name = 'Ahmed';  
-- 93. Find managers with more than one employee.
select e2.Employee_Name as manager_name, count( e1.Employee_Name) as employee_names 
 from employees e1 join employees e2 on e1.Manager_ID = e2.Employee_ID group by e2.Employee_Name,  e1.Employee_Name
 having count( e1.Employee_Name) > 1;  
 
-- DROP TABLE IF EXISTS employees;
-- CREATE TABLE employees (
--     Employee_ID INT PRIMARY KEY,
--     Employee_Name VARCHAR(50),
--     Department VARCHAR(30),
--     Manager_ID INT
-- );

-- INSERT INTO employees VALUES
-- (1, 'Ahmed', 'Management', NULL),
-- (2, 'Sara', 'Sales', 1),
-- (3, 'Ali', 'IT', 1),
-- (4, 'Hina', 'Sales', 2),
-- (5, 'Bilal', 'IT', 3),
-- (6, 'Usman', 'IT', 3),
-- (7, 'Ayesha', 'Sales', 2);

-- CREATE TABLE customers_2025 (
--     Customer_ID INT,
--     Customer_Name VARCHAR(50)
-- );

-- INSERT INTO customers_2025 VALUES
-- (101, 'Ali'),
-- (102, 'Sara'),
-- (103, 'Hina'),
-- (104, 'Bilal');

-- CREATE TABLE customers_2026 (
--     Customer_ID INT,
--     Customer_Name VARCHAR(50)
-- );

-- INSERT INTO customers_2026 VALUES
-- (103, 'Hina'),
-- (104, 'Bilal'),
-- (105, 'Usman'),
-- (106, 'Ayesha');

select * from employees;
select * from customers_2025;
select * from customers_2026;

-- Recursive CTE practice
-- Display Ahmed and all employees under him.
WITH RECURSIVE employee_tree AS (SELECT Employee_ID, Employee_Name, Manager_ID FROM employees WHERE Employee_ID = 1 union all
select e.Employee_ID, e.Employee_Name, e.Manager_ID from employees e join employee_tree t on e.Manager_ID = t.Employee_ID)
select * from employee_tree;
-- 2. Display the complete employee hierarchy.
with recursive employee_tree as(select Employee_ID, Employee_Name, Manager_ID, 0 as level FROM employees where Manager_ID is null union all
select e.Employee_ID, e.Employee_Name, e.Manager_ID, t.level + 1 from employees e join employee_tree t on e.Manager_ID = t.Employee_ID)
select * from employee_tree order by level, Employee_ID;
-- 3. Show each employee's level:
-- Ahmed → Level 0
-- Sara  → Level 1
-- Hina  → Level 2
with recursive employee_tree as(select Employee_ID, Employee_Name, Manager_ID, 0 as level from employees where Manager_ID is null union all 
select e.Employee_ID, e.Employee_Name, e.Manager_ID,t.level + 1 from employees e join employee_tree t on e.Manager_ID = t.Employee_ID)
select Employee_Name, level from employee_tree order by level, Employee_ID;
-- 4. Find everyone under Ali.
with recursive employee_tree as (select Employee_ID, Employee_Name, Manager_ID, 0 as level from employees where Employee_Name = 'Ali' union all
select e.Employee_ID, e.Employee_Name, e.Manager_ID,t.level + 1 from employees e join employee_tree t on e.Manager_ID = t.Employee_ID)
select Employee_Name, level from employee_tree where level > 0 order by level, Employee_ID;
-- 6. Display the hierarchy with indentation, like:
-- Ahmed
--   Sara
--     Hina
--     Ayesha
--   Ali
--     Bilal
--     Usman
with recursive employee_tree  as( select Employee_ID, Employee_Name, Manager_ID,0 as level,CAST(Employee_ID AS CHAR(200)) AS path 
from employees where Manager_ID is null union all 
select e.Employee_ID, e.Employee_Name, e.Manager_ID,t.level + 1, CONCAT(t.path, '-', e.Employee_ID) from employees e 
join employee_tree t on e.Manager_ID = t.Employee_ID) 
SELECT CONCAT(REPEAT('    ', level), Employee_Name) AS hierarchy FROM employee_tree ORDER BY path;
)
-- 1. EXISTS / NOT EXISTS with Employees
-- 1. Find managers who have at least one employee.
SELECT e.Employee_Name AS manager_name FROM employees e WHERE EXISTS ( SELECT 1 FROM employees e2 WHERE e2.Manager_ID = e.Employee_ID);
-- 2. Find employees who are managers of someone.
SELECT e.Employee_Name FROM employees e WHERE EXISTS (SELECT 1 FROM employees e2 WHERE e2.Manager_ID = e.Employee_ID);
-- 3. Find employees who have no one reporting to them.
SELECT e.Employee_Name FROM employees e WHERE NOT EXISTS (SELECT 1 FROM employees e2 WHERE e2.Manager_ID = e.Employee_ID);
-- 4. Find employees who have at least one employee reporting directly to them.
SELECT e.Employee_Name FROM employees e WHERE EXISTS (SELECT 1 FROM employees e2 WHERE e2.Manager_ID = e.Employee_ID);


-- Find customers from 2025 who also appear in 2026.
SELECT c25.Customer_ID, c25.Customer_Name FROM customers_2025 c25 WHERE EXISTS (SELECT 1 FROM customers_2026 c26 
WHERE c26.Customer_ID = c25.Customer_ID);
-- Find customers from 2025 who do not appear in 2026. 
SELECT c25.Customer_ID, c25.Customer_Name FROM customers_2025 c25 WHERE NOT EXISTS (SELECT 1 FROM customers_2026 c26
WHERE c26.Customer_ID = c25.Customer_ID);
-- 10. Find customers from 2026 who were also present in 2025
SELECT c26.Customer_ID, c26.Customer_Name FROM customers_2026 c26 WHERE EXISTS (SELECT 1 FROM customers_2025 c25 
WHERE c25.Customer_ID = c26.Customer_ID);
-- 11. Find customers who are completely new in 2026
SELECT c26.Customer_ID, c26.Customer_Name FROM customers_2026 c26 WHERE NOT EXISTS (SELECT 1 FROM customers_2025 c25
WHERE c25.Customer_ID = c26.Customer_ID);


 