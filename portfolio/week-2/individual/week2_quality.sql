-- rows in sales table
SELECT COUNT(*) AS rows FROM sales;

--customers and products
SELECT COUNT(*) AS customers FROM customers;
SELECT COUNT(*) AS products FROM products;

--rows, invoice, copies
SELECT COUNT(*) AS rows,
       COUNT(DISTINCT invoice_id) AS invoices,
       (COUNT(*)-COUNT(DISTINCT invoice_id)) AS copies
FROM sales;

--copies with row_number
WITH duplicates AS (
  SELECT invoice_id,
         sale_date,
         ROW_NUMBER()OVER(
          PARTITION BY invoice_id
          ORDER BY sale_date
         ) AS app_num
  FROM sales
)
SELECT COUNT(*) AS total_duplicates,
       COUNT(DISTINCT invoice_id) as total_affected_invoices
FROM duplicates
WHERE app_num > 1;

-- customers email missing
SELECT COUNT(*) AS total_rows,
       COUNT(*)-COUNT(email) AS missing_emails
FROM customers;

--What does this mean for Anna's emails?
SELECT *
FROM customers
WHERE first_name = 'Anna'
order by last_name

-- gest rows (customer_id is empty)
SELECT COUNT(*)
FROM sales
WHERE customer_id IS NULL;


--city names
SELECT COUNT(DISTINCT city)
FROM customers

--cities after making them consistent
WITH new_customers AS (
  SELECT UPPER(TRIM(city)) AS cleaned_city
  FROM customers)
SELECT COUNT(DISTINCT cleaned_city) AS num_cities
FROM new_customers;

--wrong dates
WITH wrong_data AS (
  SELECT *,
       SUBSTR(invoice_id, 5, 6) AS invoice_month,
       TO_CHAR(sale_date,'YYYYMM') AS sale_month
  FROM sales
  WHERE SUBSTR(invoice_id, 5, 6) != TO_CHAR(sale_date,'YYYYMM')
  )
SELECT COUNT(*)
FROM wrong_data;
