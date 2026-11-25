--CUSTOMERS--

SELECT * FROM customers LIMIT 10;

SELECT COUNT(*) AS total_rows FROM customers;

SELECT
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_name = 'customers';

SELECT
    customer_unique_id,
    COUNT(*)
FROM customers
GROUP BY customer_unique_id
HAVING COUNT(*) > 1
ORDER BY COUNT(*) DESC;

SELECT
    COUNT(*) FILTER (WHERE customer_id IS NULL) AS customer_id_nulls,
    COUNT(*) FILTER (WHERE customer_unique_id IS NULL) AS customer_unique_id_nulls,
    COUNT(*) FILTER (WHERE customer_zip_code_prefix IS NULL) AS zip_nulls,
    COUNT(*) FILTER (WHERE customer_city IS NULL) AS city_nulls,
    COUNT(*) FILTER (WHERE customer_state IS NULL) AS state_nulls
FROM customers;

SELECT
    COUNT(*) FILTER (WHERE TRIM(customer_city) = '') AS blank_city,
    COUNT(*) FILTER (WHERE TRIM(customer_state) = '') AS blank_state
FROM customers;

SELECT DISTINCT customer_state
FROM customers
ORDER BY customer_state;

SELECT
    customer_state,
    COUNT(*) AS customers
FROM customers
GROUP BY customer_state
ORDER BY customers DESC;

SELECT DISTINCT customer_city
FROM customers
ORDER BY customer_city
LIMIT 50;

SELECT COUNT(DISTINCT customer_unique_id) AS unique_customers
FROM customers;

--SELLERS--