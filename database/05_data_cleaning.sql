CREATE SCHEMA cleaned_olist;

---------
--CUSTOMERS--
----------

DROP TABLE IF EXISTS cleaned_olist.customers;

CREATE TABLE cleaned_olist.customers (
    customer_id TEXT PRIMARY KEY,
    customer_unique_id TEXT NOT NULL,
    customer_zip_code_prefix VARCHAR(5),
    customer_city TEXT,
    customer_state CHAR(2)
);

INSERT INTO cleaned_olist.customers
(
    customer_id,
    customer_unique_id,
    customer_zip_code_prefix,
    customer_city,
    customer_state
)
SELECT
    customer_id,
    customer_unique_id,
    LPAD(customer_zip_code_prefix::TEXT, 5, '0'),
    TRIM(customer_city),
    customer_state
FROM olist.customers;

SELECT * FROM cleaned_olist.customers LIMIT 10;

SELECT
    COUNT(*) AS rows,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM cleaned_olist.customers;

----------
--GEOLOCATION--
----------- 
DROP TABLE IF EXISTS cleaned_olist.geolocation;

CREATE TABLE cleaned_olist.geolocation (
    geolocation_zip_code_prefix VARCHAR(5),
    geolocation_lat NUMERIC,
    geolocation_lng NUMERIC,
    geolocation_city TEXT,
    geolocation_state CHAR(2)
);

INSERT INTO cleaned_olist.geolocation
(
    geolocation_zip_code_prefix,
    geolocation_lat,
    geolocation_lng,
    geolocation_city,
    geolocation_state
)
SELECT DISTINCT
    LPAD(geolocation_zip_code_prefix::TEXT, 5, '0'),
    geolocation_lat,
    geolocation_lng,
    LOWER(TRIM(geolocation_city)),
    geolocation_state
FROM olist.geolocation;

-----------------
---ORDER ITEMS---
-----------------
DROP TABLE IF EXISTS cleaned_olist.order_items;

CREATE TABLE cleaned_olist.order_items (
    order_id TEXT NOT NULL,
    order_item_id INTEGER NOT NULL,
    product_id TEXT,
    seller_id TEXT,
    shipping_limit_date TIMESTAMP,
    price NUMERIC(10,2),
    freight_value NUMERIC(10,2)
);

INSERT INTO cleaned_olist.order_items
(
    order_id,
    order_item_id,
    product_id,
    seller_id,
    shipping_limit_date,
    price,
    freight_value
)
SELECT
    order_id,
    order_item_id,
    product_id,
    seller_id,
    shipping_limit_date::TIMESTAMP,
    price,
    freight_value
FROM olist.order_items;

------------
---ORDER PAYMENTS---
------------
DROP TABLE IF EXISTS cleaned_olist.order_payments;

CREATE TABLE cleaned_olist.order_payments (
    order_id TEXT NOT NULL,
    payment_sequential INTEGER NOT NULL,
    payment_type TEXT,
    payment_installments INTEGER,
    payment_value NUMERIC(10,2)
);

INSERT INTO cleaned_olist.order_payments
(
    order_id,
    payment_sequential,
    payment_type,
    payment_installments,
    payment_value
)
SELECT
    order_id,
    payment_sequential,
    TRIM(payment_type),
    payment_installments,
    payment_value
FROM olist.order_payments;

-------------
--ORDER REVIEWS--
---------------
DROP TABLE IF EXISTS cleaned_olist.order_reviews;

CREATE TABLE cleaned_olist.order_reviews (
    review_id TEXT,
    order_id TEXT NOT NULL,
    review_score INTEGER,
    review_comment_title TEXT,
    review_comment_message TEXT,
    review_creation_date TIMESTAMP,
    review_answer_timestamp TIMESTAMP
);

INSERT INTO cleaned_olist.order_reviews
(
    review_id,
    order_id,
    review_score,
    review_comment_title,
    review_comment_message,
    review_creation_date,
    review_answer_timestamp
)
SELECT
    review_id,
    order_id,
    review_score,
    NULLIF(TRIM(review_comment_title), ''),
    NULLIF(TRIM(review_comment_message), ''),
    review_creation_date::TIMESTAMP,
    review_answer_timestamp::TIMESTAMP
FROM olist.order_reviews;

---------------
--ORDERS--
-------------
DROP TABLE IF EXISTS cleaned_olist.orders;

CREATE TABLE cleaned_olist.orders (
    order_id TEXT PRIMARY KEY,
    customer_id TEXT NOT NULL,
    order_status TEXT,
    order_purchase_timestamp TIMESTAMP,
    order_approved_at TIMESTAMP,
    order_delivered_carrier_date TIMESTAMP,
    order_delivered_customer_date TIMESTAMP,
    order_estimated_delivery_date TIMESTAMP
);

INSERT INTO cleaned_olist.orders
(
    order_id,
    customer_id,
    order_status,
    order_purchase_timestamp,
    order_approved_at,
    order_delivered_carrier_date,
    order_delivered_customer_date,
    order_estimated_delivery_date
)
SELECT
    order_id,
    customer_id,
    TRIM(order_status),
    order_purchase_timestamp::TIMESTAMP,
    order_approved_at::TIMESTAMP,
    order_delivered_carrier_date::TIMESTAMP,
    order_delivered_customer_date::TIMESTAMP,
    order_estimated_delivery_date::TIMESTAMP
FROM olist.orders;

----------------
--PRODUCTS--
----------------
DROP TABLE IF EXISTS cleaned_olist.products;

CREATE TABLE cleaned_olist.products (
    product_id TEXT PRIMARY KEY,
    product_category_name TEXT,
    product_name_length INTEGER,
    product_description_length INTEGER,
    product_photos_qty INTEGER,
    product_weight_g INTEGER,
    product_length_cm INTEGER,
    product_height_cm INTEGER,
    product_width_cm INTEGER
);

INSERT INTO cleaned_olist.products
(
    product_id,
    product_category_name,
    product_name_length,
    product_description_length,
    product_photos_qty,
    product_weight_g,
    product_length_cm,
    product_height_cm,
    product_width_cm
)
SELECT
    product_id,
    NULLIF(TRIM(product_category_name), ''),
    product_name_lenght,
    product_description_lenght,
    product_photos_qty,
    product_weight_g,
    product_length_cm,
    product_height_cm,
    product_width_cm
FROM olist.products;

---------------------
--SELLERS--
---------------------
DROP TABLE IF EXISTS cleaned_olist.sellers;

CREATE TABLE cleaned_olist.sellers (
    seller_id TEXT PRIMARY KEY,
    seller_zip_code_prefix VARCHAR(5),
    seller_city TEXT,
    seller_state CHAR(2)
);

INSERT INTO cleaned_olist.sellers
(
    seller_id,
    seller_zip_code_prefix,
    seller_city,
    seller_state
)
SELECT
    seller_id,
    LPAD(seller_zip_code_prefix::TEXT, 5, '0'),
    TRIM(seller_city),
    seller_state
FROM olist.sellers;

---------------------
--product_category_name_translation--
---------------------
DROP TABLE IF EXISTS cleaned_olist.product_category_name_translation;

CREATE TABLE cleaned_olist.product_category_name_translation (
    product_category_name TEXT PRIMARY KEY,
    product_category_name_english TEXT NOT NULL
);

INSERT INTO cleaned_olist.product_category_name_translation
(
    product_category_name,
    product_category_name_english
)
SELECT
    TRIM(product_category_name),
    TRIM(product_category_name_english)
FROM olist.product_category_translation;


