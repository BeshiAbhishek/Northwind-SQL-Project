/* 
List all unique countries from the Customers table (use DISTINCT).

Show all products sorted by unit price descending.

List all orders where ship region is NULL (no region mentioned).

*/

-- 1. List all unique countries from the Customers table (use DISTINCT).
SELECT DISTINCT country
FROM customers
ORDER BY country;

--2. Show all products sorted by unit price descending.
SELECT product_name, unit_price
FROM products 
ORDER BY unit_price DESC

--3. List all orders where ship region is NULL (no region mentioned).
SELECT *
FROM orders
WHERE ship_region IS NULL;