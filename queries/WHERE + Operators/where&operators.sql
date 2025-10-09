/* 
Find all orders shipped between ‘1997-01-01’ and ‘1997-12-31’.

Show the products whose price is between 10 and 20.

Get all customers whose company name starts with ‘A’.

List employees whose title is either Sales Representative or Sales Manager.

Find products supplied by SupplierIDs 1, 3, or 5.
*/

-- 1. Find all orders shipped between ‘1997-01-01’ and ‘1997-12-31’.
SELECT *
FROM orders 
WHERE shipped_date between '1997-01-01' and '1997-12-31';
--OR
SELECT *
FROM orders
WHERE EXTRACT(YEAR FROM shipped_date) = 1997;

-- 2. Show the products whose price is between 10 and 20.
SELECT product_name, unit_price 
FROM products 
WHERE unit_price between 10 and 20;

-- 3. Get all customers whose company name starts with ‘A’.
SELECT contact_name, company_name
FROM customers
WHERE company_name LIKE 'A%';

-- 4. List employees whose title is either Sales Representative or Sales Manager.
SELECT first_name || ' ' || last_name AS employee_name, title
FROM employees
WHERE title IN ('Sales Representative', 'Sales Manager');

-- 5. Find products supplied by SupplierIDs 1, 3, or 5.
SELECT *
FROM suppliers
WHERE supplier_id IN (1,3,5);
