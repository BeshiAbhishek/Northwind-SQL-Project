--Here are all the Queries--
/* List all the customers from Germany.

Display the first name, last name, and hire date of all employees.

Show all products that are out of stock.

List all suppliers located in the USA or UK.

Get all orders placed in the year 1997. */

-- 1. List all the customers from Germany
SELECT contact_name 
FROM customers 
WHERE country = 'Germany';

-- 2. Display the first name, last name, and hire date of all employees.
SELECT first_name, last_name, hire_date 
FROM employees;

-- 3. Show all products that are out of stock
SELECT product_name
FROM products 
WHERE units_in_stock = 0;

-- 4. List all suppliers located in the USA or UK.
SELECT supplier_id, company_name
FROM suppliers
WHERE country = 'USA' or country = 'UK';
-- OR
SELECT supplier_id, company_name
FROM suppliers
WHERE country IN ('USA','UK');

-- 5. Get all orders placed in the year 1997.
SELECT * 
FROM orders 
WHERE EXTRACT(YEAR FROM order_date) = 1997;