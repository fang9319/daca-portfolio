
--U1 step 7	Try it yourself: sales in Tartu
SELECT COUNT(*)
FROM sales
WHERE store_location = 'Tartu' AND total_price > 0;
--Conclusion: 1764 sales in Tartu

--U2 step 7	Try it yourself: customers with an email who never bought
SELECT COUNT(*)
FROM customers
LEFT JOIN sales ON customers.customer_id = sales.customer_id
WHERE customers.email IS NOT NULL AND invoice_id IS NULL;
--conclusion: 520 customers with an email never buy

--U3 step 7	Try it yourself: footwear sales in Pärnu
SELECT COUNT(*)
FROM sales
LEFT JOIN products ON sales.product_id = products. product_id
WHERE category = 'jalanõusid' and store_location = 'Pärnu';
--conclusion: 217 footwear sales in parnu.

--Query 1. Best customers with their category.
SELECT
 c.first_name || ' ' || c.last_name AS customer_name,
 p.category,
 SUM(s.total_price) AS total_spend
FROM sales s
INNER JOIN customers c ON s.customer_id = c.customer_id
INNER JOIN products p ON p.product_id = s.product_id
GROUP BY c.customer_id, c.first_name, c.last_name, p.category
ORDER BY total_spend desc
LIMIT 20;
--conclusion: Tiina Pärn from footwear 10940.40, Priit Rand from women clothes 8989.01, Laura Tammik from men clothes 7530.51;

--Query 2. Customers who never bought, by city
SELECT COUNT(*) AS cunstomers_never_buy,
       c.city AS city
FROM customers c
LEFT JOIN sales s ON c.customer_id = s.customer_id
WHERE sale_id IS null
GROUP BY c.city
ORDER BY cunstomers_never_buy DESC;
--Conclusion: tallinn has 231 -- the highest number of customers never bought things from us.

-- Query 3. Unsold products by category
SELECT p.category,
       COUNT(p.product_id) AS unsold_products
FROM products AS p
LEFT JOIN sales AS s ON p.product_id = s.product_id
WHERE s.product_id IS NULL
GROUP BY p.category
ORDER BY unsold_products DESC;
--conclusion: accessories has 5 products never sold.


