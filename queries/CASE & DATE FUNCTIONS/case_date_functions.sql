/* For each product, show: Product name, Unit price

A label:
“Low Price” if < 20
“Medium Price” if between 20–50
“High Price” if > 50   */

-- Show orders with the order month name (use DATE_PART or TO_CHAR on order_date).

-- 1.
 /* For each product, show: Product name, Unit price
A label:
“Low Price” if < 20
“Medium Price” if between 20–50
“High Price” if > 50   */
SELECT product_name,
       unit_price,
       CASE
           WHEN unit_price < 20 THEN 'Low Price'
           WHEN unit_price BETWEEN 20 AND 50 THEN 'Medium Price'
           ELSE 'High Price'
       END AS price_category
FROM products;

--2. Show orders with the order month name (use DATE_PART or TO_CHAR on order_date).
SELECT order_id, EXTRACT(MONTH FROM order_date) AS order_month
FROM orders
