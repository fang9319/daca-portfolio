--have a look
SELECT channel, store_location, payment_method
FROM sales
LIMIT 10;
select count(*)
from sales;

-- Query 1: Identify all sales channels

SELECT DISTINCT channel
FROM sales;


-- Query 2: Identify all store locations

SELECT DISTINCT store_location
FROM sales;


-- Query 3: Identify all payment methods

SELECT DISTINCT payment_method
FROM sales;


-- Query 4: Explore online transactions

SELECT *
FROM sales
WHERE channel = 'online'
ORDER BY total_price DESC
LIMIT 15;


-- Query 5: Count missing store locations

SELECT COUNT(*) AS missing_store_location
FROM sales
WHERE store_location IS NULL;

--COUNT TRANSACTIONS PER STORE LOCATION
SELECT store_location, COUNT(*) AS transaction_count
FROM sales
WHERE store_location IS NOT NULL
GROUP BY store_location
ORDER BY transaction_count DESC;

-- Number of online transactions
SELECT
    SUM(CASE WHEN store_location IS NULL
        THEN 1 ELSE 0 END) AS transaction_online,

    SUM(CASE WHEN store_location IS NOT NULL
        THEN 1 ELSE 0 END) AS transaction_offline,

    ROUND(
        100.0 * SUM(CASE WHEN store_location IS NULL
            THEN 1 ELSE 0 END)
        / NULLIF(SUM(1), 0), 2
    ) AS online_transaction_pct

FROM sales;

--FIND CASHPAYMENTS IN TARTU
SELECT * FROM sales
WHERE payment_method = 'sularaha'
  AND store_location = 'Tartu'
ORDER BY total_price DESC
LIMIT 10;


-- how much sales happens online versus in stores
SELECT
    SUM(CASE WHEN store_location IS NULL
        THEN total_price ELSE 0 END) AS sales_online,

    SUM(CASE WHEN store_location IS NOT NULL
        THEN total_price ELSE 0 END) AS sales_offline,

    ROUND(
        100.0 * SUM(CASE WHEN store_location IS NULL
            THEN total_price ELSE 0 END)
        / NULLIF(SUM(total_price), 0), 2
    ) AS online_sales_pct

FROM sales;

