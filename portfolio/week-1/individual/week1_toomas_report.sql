--Query 1. How many duplicates are there?
SELECT COUNT(*)-COUNT(DISTINCT invoice_id)
FROM sales;

--Query 2. Are there any empty values?
SELECT COUNT(*)
FROM sales
WHERE customer_id IS NULL;

--Query 3. What are the 10 largest sales?
SELECT *
FROM sales
ORDER BY total_price DESC;

--Query 4. How many sales are 0 euros or less? 
SELECT COUNT(*) AS sales_count,
       COUNT(DISTINCT invoice_id) AS unique_invoices
FROM sales
WHERE total_price <= 0;


--U1 step 5 Try it yourself: smallest sale
SELECT MIN(total_price)
FROM sales;

--U2 step 6 Try it yourself: Tartu customers
SELECT COUNT(DISTINCT customer_id)
FROM customers
WHERE city = 'Tartu';

--U3 step 6 Try it yourself: products, categories, price missing
SELECT COUNT(DISTINCT product_id) AS unique_products,
       COUNT(DISTINCT category) AS unique_categories,
       (SELECT COUNT(*) 
        FROM products 
        WHERE cost_price IS NULL) AS missing_cost_price
FROM products;

