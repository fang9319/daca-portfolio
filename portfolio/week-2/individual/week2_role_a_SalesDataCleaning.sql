--Question1: How many duplicates are there? 
SELECT COUNT(*)- COUNT(DISTINCT invoice_id) AS extra_copies
FROM sales;
--result:5116
--Our table has 15234 rows, and 5116 of them are duplicates.

--Question2: Are there any empty values?
SELECT COUNT(*) 
FROM sales 
WHERE customer_id IS NULL;
--result:1482
--1482 sales rows have no customer.

--Question3: What are the 10 largest sales? 
SELECT sale_id, customer_id, total_price
FROM sales
ORDER BY total_price DESC
LIMIT 10;
--result: sale_id,customer_id,total_price 2407,2073,2170.40
--The largest sale was 2170.40 euros and it is in the table 2 times.


--Question4: How many sales are 0 euros or less? 
SELECT COUNT(*) AS rows, COUNT(DISTINCT invoice_id) AS invoices
FROM sales
WHERE total_price <= 0;
--result: rows,invoices 305,302
--305 sales rows are 0 euros or less; these are refunds.

--Question: smallest sale
SELECT MIN(total_price) AS smallest_sale
FROM sales;

--Question: Tartu customers
SELECT COUNT(DISTINCT customer_id)
FROM customers
WHERE city = 'Tartu';

--Question: products, categories, price missing
SELECT COUNT(*) AS number_of_rows, 
COUNT(DISTINCT category) AS number_of_category,
(SELECT COUNT(*) FROM products WHERE cost_price IS NULL) AS MISSING_PRICE
FROM products

