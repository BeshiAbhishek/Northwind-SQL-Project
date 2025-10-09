/* 
Find the total number of customers in each country.

Show total sales (quantity × unit price) per product.

Display the average freight cost per shipping country.

Get the number of orders handled by each employee.

Find categories having more than 10 products.

*/

--1. Find the total number of customers in each country.
SELECT country, COUNT(customer_id) AS total_no_of_customers
FROM customers 
GROUP BY country
ORDER BY country;

--2. Show total sales (quantity × unit price) per product.
SELECT p.product_name, ROUND(CAST(SUM(o.unit_price * o.quantity) AS numeric), 2) AS total_sales 
--we cast the SUM result to numeric using ::numeric or CAST(... AS numeric) because ROUND() supports only numeric values with precision argument
FROM order_details o
JOIN products p ON o.product_id = p.product_id 
GROUP BY p.product_name 
ORDER BY total_sales DESC;

--3. Display the average freight cost per shipping country.
SELECT ship_country, ROUND(CAST(AVG(freight) AS numeric),2) AS avg_freight
FROM orders 
GROUP BY ship_country
ORDER BY avg_freight DESC

--4. Get the number of orders handled by each employee.
SELECT employee_id,COUNT(order_id) AS no_of_orders_handled_by_emp
FROM orders
GROUP BY employee_id
ORDER BY employee_id;

--5. Find categories having more than 10 products.
SELECT c.category_name, COUNT(p.product_id) AS product_count
FROM categories c 
JOIN products p ON c.category_id = p.category_id 
GROUP BY c.category_name
HAVING COUNT(p.product_name) >= 10;