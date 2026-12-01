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

-- to check for empty strings in city & state --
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

SELECT COUNT(DISTINCT customer_unique_id) AS unique_customers
FROM customers;

--GEOLOCATION--
SELECT * FROM geolocation LIMIT 10;

SELECT COUNT(*) AS total_rows FROM geolocation;

SELECT
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_name = 'geolocation';

SELECT
    COUNT(*) FILTER (WHERE geolocation_zip_code_prefix IS NULL) AS zip_nulls,
    COUNT(*) FILTER (WHERE geolocation_lat IS NULL) AS latitude_nulls,
    COUNT(*) FILTER (WHERE geolocation_lng IS NULL) AS longitude_nulls,
    COUNT(*) FILTER (WHERE geolocation_city IS NULL) AS city_nulls,
    COUNT(*) FILTER (WHERE geolocation_state IS NULL) AS state_nulls
FROM geolocation;

SELECT
    COUNT(*) FILTER (WHERE TRIM(geolocation_city) = '') AS blank_city,
    COUNT(*) FILTER (WHERE TRIM(geolocation_state) = '') AS blank_state
FROM geolocation;

SELECT DISTINCT geolocation_state
FROM geolocation
ORDER BY geolocation_state;

SELECT DISTINCT geolocation_city
FROM geolocation
ORDER BY geolocation_city
LIMIT 50;

SELECT
    geolocation_zip_code_prefix,
    geolocation_lat,
    geolocation_lng,
    geolocation_city,
    geolocation_state,
    COUNT(*) AS duplicate_count
FROM geolocation
GROUP BY
    geolocation_zip_code_prefix,
    geolocation_lat,
    geolocation_lng,
    geolocation_city,
    geolocation_state
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC;

--ORDER ITEMS--
SELECT * FROM order_items LIMIT 10;

SELECT COUNT(*) AS total_rows FROM order_items;

SELECT
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_name = 'order_items';

SELECT
    order_id,
    order_item_id,
    COUNT(*) AS duplicate_count
FROM order_items
GROUP BY order_id, order_item_id
HAVING COUNT(*) > 1;

SELECT
    COUNT(*) FILTER (WHERE order_id IS NULL) AS order_id_nulls,
    COUNT(*) FILTER (WHERE order_item_id IS NULL) AS order_item_id_nulls,
    COUNT(*) FILTER (WHERE product_id IS NULL) AS product_id_nulls,
    COUNT(*) FILTER (WHERE seller_id IS NULL) AS seller_id_nulls,
    COUNT(*) FILTER (WHERE shipping_limit_date IS NULL) AS shipping_date_nulls,
    COUNT(*) FILTER (WHERE price IS NULL) AS price_nulls,
    COUNT(*) FILTER (WHERE freight_value IS NULL) AS freight_nulls
FROM order_items;

SELECT
    COUNT(*) FILTER (WHERE price < 0) AS negative_prices,
    COUNT(*) FILTER (WHERE freight_value < 0) AS negative_freight
FROM order_items;

SELECT
    MIN(price) AS minimum_price,
    MAX(price) AS maximum_price,
    AVG(price) AS average_price
FROM order_items;

SELECT
    MIN(freight_value) AS minimum_freight,
    MAX(freight_value) AS maximum_freight,
    AVG(freight_value) AS average_freight
FROM order_items;

SELECT
    COUNT(DISTINCT order_id) AS unique_orders,
    COUNT(DISTINCT product_id) AS unique_products,
    COUNT(DISTINCT seller_id) AS unique_sellers
FROM order_items;

--ORDER PAYMENTS--
SELECT * FROM order_payments LIMIT 10;

SELECT COUNT(*) AS total_rows FROM order_payments;

SELECT
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_name = 'order_payments';

SELECT
    order_id,
    payment_sequential,
    COUNT(*) AS duplicate_count
FROM order_payments
GROUP BY order_id, payment_sequential
HAVING COUNT(*) > 1;

SELECT
    COUNT(*) FILTER (WHERE order_id IS NULL) AS order_id_nulls,
    COUNT(*) FILTER (WHERE payment_sequential IS NULL) AS payment_sequential_nulls,
    COUNT(*) FILTER (WHERE payment_type IS NULL) AS payment_type_nulls,
    COUNT(*) FILTER (WHERE payment_installments IS NULL) AS installments_nulls,
    COUNT(*) FILTER (WHERE payment_value IS NULL) AS payment_value_nulls
FROM order_payments;

SELECT
    COUNT(*) FILTER (WHERE payment_value < 0) AS negative_payment_values,
    COUNT(*) FILTER (WHERE payment_installments < 0) AS negative_installments
FROM order_payments;

SELECT
    MIN(payment_value) AS minimum_payment,
    MAX(payment_value) AS maximum_payment,
    AVG(payment_value) AS average_payment
FROM order_payments;

SELECT
    MIN(payment_installments) AS minimum_installments,
    MAX(payment_installments) AS maximum_installments,
    AVG(payment_installments) AS average_installments
FROM order_payments;

SELECT DISTINCT payment_type
FROM order_payments
ORDER BY payment_type;

SELECT
    payment_type,
    COUNT(*) AS payment_count
FROM order_payments
GROUP BY payment_type
ORDER BY payment_count DESC;

SELECT
    COUNT(DISTINCT order_id) AS unique_orders,
    COUNT(*) AS total_payment_records
FROM order_payments;

SELECT
    order_id,
    COUNT(*) AS payment_records
FROM order_payments
GROUP BY order_id
HAVING COUNT(*) > 1
ORDER BY payment_records DESC;

SELECT
    payment_installments,
    COUNT(*) AS occurrences
FROM order_payments
GROUP BY payment_installments
ORDER BY payment_installments;

SELECT
    COUNT(DISTINCT order_id) AS orders_with_payments
FROM order_payments;

--ORDER REVIEWS--
SELECT * FROM order_reviews LIMIT 10;

SELECT COUNT(*) AS total_rows FROM order_reviews;

SELECT
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_name = 'order_reviews';

SELECT
    review_id,
    order_id,
    COUNT(*) AS duplicate_count
FROM order_reviews
GROUP BY review_id, order_id
HAVING COUNT(*) > 1;

SELECT
    COUNT(*) FILTER (WHERE review_id IS NULL) AS review_id_nulls,
    COUNT(*) FILTER (WHERE order_id IS NULL) AS order_id_nulls,
    COUNT(*) FILTER (WHERE review_score IS NULL) AS review_score_nulls,
    COUNT(*) FILTER (WHERE review_comment_title IS NULL) AS title_nulls,
    COUNT(*) FILTER (WHERE review_comment_message IS NULL) AS message_nulls,
    COUNT(*) FILTER (WHERE review_creation_date IS NULL) AS creation_date_nulls,
    COUNT(*) FILTER (WHERE review_answer_timestamp IS NULL) AS answer_timestamp_nulls
FROM order_reviews;

SELECT
    MIN(review_score) AS minimum_score,
    MAX(review_score) AS maximum_score,
    AVG(review_score) AS average_score
FROM order_reviews;

SELECT DISTINCT review_score FROM order_reviews ORDER BY review_score;

SELECT
    review_score,
    COUNT(*) AS review_count
FROM order_reviews
GROUP BY review_score
ORDER BY review_score;

SELECT
    COUNT(*) FILTER (WHERE TRIM(review_comment_title) = '') AS blank_titles,
    COUNT(*) FILTER (WHERE TRIM(review_comment_message) = '') AS blank_messages
FROM order_reviews;

SELECT
    COUNT(DISTINCT review_id) AS unique_reviews,
    COUNT(DISTINCT order_id) AS reviewed_orders,
    COUNT(*) AS total_reviews
FROM order_reviews;

SELECT
    MIN(review_creation_date) AS earliest_review_date,
    MAX(review_creation_date) AS latest_review_date
FROM order_reviews;

SELECT
    MIN(review_answer_timestamp) AS earliest_answer_date,
    MAX(review_answer_timestamp) AS latest_answer_date
FROM order_reviews;

SELECT
    COUNT(*) AS invalid_date_sequence
FROM order_reviews
WHERE review_answer_timestamp < review_creation_date;

--ORDERS--
SELECT * FROM orders LIMIT 10;

SELECT COUNT(*) AS total_rows FROM orders; 

SELECT
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_name = 'orders';

SELECT
    order_id,
    COUNT(*) AS duplicate_count
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

SELECT
    COUNT(*) FILTER (WHERE order_id IS NULL) AS order_id_nulls,
    COUNT(*) FILTER (WHERE customer_id IS NULL) AS customer_id_nulls,
    COUNT(*) FILTER (WHERE order_status IS NULL) AS status_nulls,
    COUNT(*) FILTER (WHERE order_purchase_timestamp IS NULL) AS purchase_date_nulls,
    COUNT(*) FILTER (WHERE order_approved_at IS NULL) AS approved_date_nulls,
    COUNT(*) FILTER (WHERE order_delivered_carrier_date IS NULL) AS carrier_date_nulls,
    COUNT(*) FILTER (WHERE order_delivered_customer_date IS NULL) AS delivered_date_nulls,
    COUNT(*) FILTER (WHERE order_estimated_delivery_date IS NULL) AS estimated_date_nulls
FROM orders;

SELECT
    order_status,
    COUNT(*) AS order_count
FROM orders
GROUP BY order_status
ORDER BY order_count DESC;

SELECT
    MIN(order_purchase_timestamp) AS earliest_purchase,
    MAX(order_purchase_timestamp) AS latest_purchase
FROM orders;

SELECT
    MIN(order_delivered_customer_date) AS earliest_delivery,
    MAX(order_delivered_customer_date) AS latest_delivery
FROM orders;

SELECT
    COUNT(*) AS missing_delivery_dates
FROM orders
WHERE order_status = 'delivered'
AND order_delivered_customer_date IS NULL;

SELECT
    order_status,
    COUNT(*) FILTER (WHERE order_delivered_customer_date IS NULL) AS missing_delivery_dates
FROM orders
GROUP BY order_status
ORDER BY order_status;

--PRODUCTS--
SELECT * FROM products LIMIT 10;

SELECT COUNT(*) AS total_rows FROM products;

SELECT
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_name = 'products';

SELECT
    product_id,
    COUNT(*) AS duplicate_count
FROM products
GROUP BY product_id
HAVING COUNT(*) > 1;

SELECT
    COUNT(*) FILTER (WHERE product_id IS NULL) AS product_id_nulls,
    COUNT(*) FILTER (WHERE product_category_name IS NULL) AS category_nulls,
    COUNT(*) FILTER (WHERE product_name_lenght IS NULL) AS name_length_nulls,
    COUNT(*) FILTER (WHERE product_description_lenght IS NULL) AS description_length_nulls,
    COUNT(*) FILTER (WHERE product_photos_qty IS NULL) AS photos_nulls,
    COUNT(*) FILTER (WHERE product_weight_g IS NULL) AS weight_nulls,
    COUNT(*) FILTER (WHERE product_length_cm IS NULL) AS length_nulls,
    COUNT(*) FILTER (WHERE product_height_cm IS NULL) AS height_nulls,
    COUNT(*) FILTER (WHERE product_width_cm IS NULL) AS width_nulls
FROM products;

SELECT
    COUNT(*) FILTER (WHERE product_name_lenght < 0) AS invalid_name_length,
    COUNT(*) FILTER (WHERE product_description_lenght < 0) AS invalid_description_length,
    COUNT(*) FILTER (WHERE product_photos_qty < 0) AS invalid_photos,
    COUNT(*) FILTER (WHERE product_weight_g < 0) AS invalid_weight,
    COUNT(*) FILTER (WHERE product_length_cm < 0) AS invalid_length,
    COUNT(*) FILTER (WHERE product_height_cm < 0) AS invalid_height,
    COUNT(*) FILTER (WHERE product_width_cm < 0) AS invalid_width
FROM products;

SELECT
    MIN(product_weight_g) AS minimum_weight,
    MAX(product_weight_g) AS maximum_weight,
    AVG(product_weight_g) AS average_weight
FROM products;

SELECT
    COUNT(DISTINCT product_id) AS unique_products,
    COUNT(DISTINCT product_category_name) AS unique_categories
FROM products;

SELECT
    product_category_name,
    COUNT(*) AS product_count
FROM products
GROUP BY product_category_name
ORDER BY product_count DESC;

SELECT
    COUNT(*) AS blank_categories
FROM products
WHERE TRIM(product_category_name) = '';

SELECT
    COUNT(*) AS products_without_photos
FROM products
WHERE product_photos_qty IS NULL
   OR product_photos_qty = 0;

--SELLERS--
SELECT * FROM sellers LIMIT 10;

SELECT COUNT(*) AS total_rows FROM sellers;

SELECT
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns WHERE table_name = 'sellers';

SELECT
    seller_id,
    COUNT(*) AS duplicate_count
FROM sellers 
GROUP BY seller_id
HAVING COUNT(*) > 1;

SELECT
    COUNT(*) FILTER (WHERE seller_id IS NULL) AS seller_id_nulls,
    COUNT(*) FILTER (WHERE seller_zip_code_prefix IS NULL) AS zip_code_nulls,
    COUNT(*) FILTER (WHERE seller_city IS NULL) AS city_nulls,
    COUNT(*) FILTER (WHERE seller_state IS NULL) AS state_nulls
FROM sellers;

SELECT
    COUNT(*) FILTER (WHERE TRIM(seller_city) = '') AS blank_city,
    COUNT(*) FILTER (WHERE TRIM(seller_state) = '') AS blank_state
FROM sellers;

SELECT DISTINCT seller_state
FROM sellers
ORDER BY seller_state;

SELECT
    seller_state,
    COUNT(*) AS seller_count
FROM sellers
GROUP BY seller_state
ORDER BY seller_count DESC;

--PRODUCTS CATEGORIES--
SELECT * FROM product_category_translation
LIMIT 10;

SELECT COUNT(*) AS total_rows FROM product_category_translation;

SELECT
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_name = 'product_category_translation';

SELECT
    product_category_name,
    COUNT(*) AS duplicate_count
FROM product_category_translation
GROUP BY product_category_name
HAVING COUNT(*) > 1;

SELECT
    COUNT(*) FILTER (WHERE product_category_name IS NULL) AS category_nulls,
    COUNT(*) FILTER (WHERE product_category_name_english IS NULL) AS english_category_nulls
FROM product_category_translation;

SELECT
    COUNT(*) FILTER (WHERE TRIM(product_category_name) = '') AS blank_category,
    COUNT(*) FILTER (WHERE TRIM(product_category_name_english) = '') AS blank_english_category
FROM product_category_translation;

SELECT
    COUNT(DISTINCT product_category_name) AS unique_portuguese_categories,
    COUNT(DISTINCT product_category_name_english) AS unique_english_categories
FROM product_category_translation;
