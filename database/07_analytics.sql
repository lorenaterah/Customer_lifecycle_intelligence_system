CREATE SCHEMA IF NOT EXISTS analytics;

DROP TABLE IF EXISTS analytics.dim_customers;

CREATE TABLE analytics.dim_customers AS
SELECT
    customer_id,
    customer_unique_id,
    customer_city,
    customer_state,
    customer_zip_code_prefix
FROM cleaned_olist.customers;

DROP TABLE IF EXISTS analytics.dim_sellers;

CREATE TABLE analytics.dim_sellers AS
SELECT
    seller_id,
    seller_city,
    seller_state,
    seller_zip_code_prefix
FROM cleaned_olist.sellers;

DROP TABLE IF EXISTS analytics.dim_products;

CREATE TABLE analytics.dim_products AS
SELECT
    p.product_id,
    p.product_category_name,
    t.product_category_name_english,
    p.product_name_length,
    p.product_description_length,
    p.product_photos_qty,
    p.product_weight_g,
    p.product_length_cm,
    p.product_height_cm,
    p.product_width_cm
FROM cleaned_olist.products p
LEFT JOIN cleaned_olist.product_category_name_translation t
ON p.product_category_name = t.product_category_name;

SELECT DISTINCT
product_category_name
FROM analytics.dim_products
WHERE product_category_name_english IS NULL
AND product_category_name IS NOT NULL;

DROP TABLE IF EXISTS analytics.dim_date;

CREATE TABLE analytics.dim_date
(
    date_id DATE PRIMARY KEY,
    year INTEGER,
    quarter INTEGER,
    month INTEGER,
    month_name TEXT,
    week INTEGER,
    day INTEGER,
    weekday TEXT,
    is_weekend BOOLEAN
);

INSERT INTO analytics.dim_date
(
    date_id,
    year,
    quarter,
    month,
    month_name,
    week,
    day,
    weekday,
    is_weekend
)
SELECT
    date_value::DATE AS date_id,
    EXTRACT(YEAR FROM date_value)::INTEGER AS year,
    EXTRACT(QUARTER FROM date_value)::INTEGER AS quarter,
    EXTRACT(MONTH FROM date_value)::INTEGER AS month,
    TO_CHAR(date_value, 'Month') AS month_name,
    EXTRACT(WEEK FROM date_value)::INTEGER AS week,
    EXTRACT(DAY FROM date_value)::INTEGER AS day,
    TO_CHAR(date_value, 'Day') AS weekday,
    CASE
        WHEN EXTRACT(ISODOW FROM date_value) IN (6,7)
        THEN TRUE
        ELSE FALSE
    END AS is_weekend
FROM generate_series(
    '2016-01-01'::DATE,
    '2018-12-31'::DATE,
    '1 day'::INTERVAL
) AS date_value;

DROP TABLE IF EXISTS analytics.fact_customer_orders;

CREATE TABLE analytics.fact_customer_orders
(
    order_id TEXT PRIMARY KEY,
    customer_id TEXT NOT NULL,
    purchase_date_id DATE NOT NULL,
    order_status TEXT,

    order_total NUMERIC(10,2),
    freight_total NUMERIC(10,2),
    payment_total NUMERIC(10,2),

    payment_installments INTEGER,

    review_score INTEGER,

    number_of_items INTEGER,
    number_of_products INTEGER,
    number_of_sellers INTEGER,

    approval_days NUMERIC,
    shipping_days NUMERIC,
    delivery_days NUMERIC,

    late_delivery_flag BOOLEAN
);

INSERT INTO analytics.fact_customer_orders
(
    order_id,
    customer_id,
    purchase_date_id,
    order_status,

    order_total,
    freight_total,
    payment_total,

    payment_installments,

    review_score,

    number_of_items,
    number_of_products,
    number_of_sellers,

    approval_days,
    shipping_days,
    delivery_days,

    late_delivery_flag
)

SELECT

    o.order_id,
    o.customer_id,
    o.order_purchase_timestamp::DATE,
    o.order_status,

    oi.order_total,
    oi.freight_total,

    p.payment_total,
    p.payment_installments,

    r.review_score,

    oi.number_of_items,
    oi.number_of_products,
    oi.number_of_sellers,

    EXTRACT(
        DAY FROM 
        (o.order_approved_at - o.order_purchase_timestamp)
    ),

    EXTRACT(
        DAY FROM 
        (o.order_delivered_carrier_date - o.order_approved_at)
    ),

    EXTRACT(
        DAY FROM 
        (o.order_delivered_customer_date - o.order_purchase_timestamp)
    ),

    CASE
        WHEN o.order_delivered_customer_date >
             o.order_estimated_delivery_date
        THEN TRUE
        ELSE FALSE
    END

FROM cleaned_olist.orders o


LEFT JOIN
(
    SELECT
        order_id,

        SUM(price) AS order_total,

        SUM(freight_value) AS freight_total,

        COUNT(*) AS number_of_items,

        COUNT(DISTINCT product_id) AS number_of_products,

        COUNT(DISTINCT seller_id) AS number_of_sellers

    FROM cleaned_olist.order_items

    GROUP BY order_id

) oi

ON o.order_id = oi.order_id


LEFT JOIN
(
    SELECT

        order_id,

        SUM(payment_value) AS payment_total,

        MAX(payment_installments) AS payment_installments

    FROM cleaned_olist.order_payments

    GROUP BY order_id

) p

ON o.order_id = p.order_id


LEFT JOIN
(
    SELECT

        order_id,

        AVG(review_score) AS review_score

    FROM cleaned_olist.order_reviews

    GROUP BY order_id

) r

ON o.order_id = r.order_id;

DROP TABLE IF EXISTS analytics.fact_order_items;

CREATE TABLE analytics.fact_order_items
(
    order_id TEXT NOT NULL,
    order_item_id INTEGER NOT NULL,

    customer_id TEXT NOT NULL,
    product_id TEXT,
    seller_id TEXT,

    purchase_date_id DATE NOT NULL,

    order_status TEXT,

    price NUMERIC(10,2),
    freight_value NUMERIC(10,2),
    total_item_value NUMERIC(10,2),

    review_score NUMERIC(3,2),

    delivery_days NUMERIC,
    late_delivery_flag BOOLEAN,

    PRIMARY KEY(order_id, order_item_id)
);

INSERT INTO analytics.fact_order_items
(
    order_id,
    order_item_id,

    customer_id,
    product_id,
    seller_id,

    purchase_date_id,

    order_status,

    price,
    freight_value,
    total_item_value,

    review_score,

    delivery_days,
    late_delivery_flag
)

SELECT

    oi.order_id,
    oi.order_item_id,

    o.customer_id,

    oi.product_id,
    oi.seller_id,

    o.order_purchase_timestamp::DATE,

    o.order_status,

    oi.price,
    oi.freight_value,

    oi.price + oi.freight_value,

    r.review_score,

    EXTRACT(
        EPOCH FROM
        (
            o.order_delivered_customer_date
            -
            o.order_purchase_timestamp
        )
    ) / 86400,

    CASE
        WHEN o.order_delivered_customer_date IS NULL THEN NULL
        WHEN o.order_delivered_customer_date >
             o.order_estimated_delivery_date
        THEN TRUE
        ELSE FALSE
    END

FROM cleaned_olist.order_items oi


LEFT JOIN cleaned_olist.orders o

ON oi.order_id = o.order_id


LEFT JOIN
(
    SELECT
        order_id,
        AVG(review_score)::NUMERIC(3,2) AS review_score
    FROM cleaned_olist.order_reviews
    GROUP BY order_id

) r

ON oi.order_id = r.order_id;