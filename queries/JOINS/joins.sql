/*
Show order ID, customer name, and employee name for each order.

Display product name, category name, and supplier name.

Find top 10 most expensive products along with their supplier names.

List orders with customer country and shipper company name.

Find each customer’s total number of orders. */

--1. Show order ID, customer name, and employee name for each order.
SELECT o.order_id, c.contact_name AS customer_name, e.first_name || '' ||  e.last_name AS employee_name
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN employees e ON o.employee_id = e.employee_id 

--2. Display product name, category name, and supplier name.
SELECT p.product_name, c.category_name, s.company_name AS supplier_name
FROM products p
JOIN categories c ON p.category_id = c.category_id
JOIN suppliers s ON p.supplier_id = s.supplier_id
ORDER BY p.product_name;

--3. Find top 10 most expensive products along with their supplier names.
SELECT p.product_name,s.company_name AS supplier_name,p.unit_price
FROM products p
JOIN suppliers s ON p.supplier_id = s.supplier_id
ORDER BY p.unit_price DESC
LIMIT 10;

--4. List orders with customer country and shipper company name.
SELECT o.order_id,c.company_name AS customer_name,c.country AS customer_country,s.company_name AS shipper_name,o.order_date
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN shippers s ON o.ship_via = s.shipper_id
ORDER BY o.order_date;

--5. Find each customer’s total number of orders.
SELECT c.company_name AS customer_name, COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.company_name
ORDER BY total_orders DESC;