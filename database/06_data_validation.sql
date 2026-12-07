--checks that every order belongs to a customer--
SELECT COUNT(*) AS orphan_orders
FROM cleaned_olist.orders o
LEFT JOIN cleaned_olist.customers c
ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

--order items belong to orders--
SELECT COUNT(*) AS orphan_order_items
FROM cleaned_olist.order_items oi
LEFT JOIN cleaned_olist.orders o
ON oi.order_id = o.order_id
WHERE o.order_id IS NULL;

SELECT COUNT(*) AS orphan_products
FROM cleaned_olist.order_items oi
LEFT JOIN cleaned_olist.products p
ON oi.product_id = p.product_id
WHERE p.product_id IS NULL;

SELECT COUNT(*) AS orphan_sellers
FROM cleaned_olist.order_items oi
LEFT JOIN cleaned_olist.sellers s
ON oi.seller_id = s.seller_id
WHERE s.seller_id IS NULL;

SELECT COUNT(*) AS orphan_payments
FROM cleaned_olist.order_payments p
LEFT JOIN cleaned_olist.orders o
ON p.order_id = o.order_id
WHERE o.order_id IS NULL;

SELECT COUNT(*) AS orphan_reviews
FROM cleaned_olist.order_reviews r
LEFT JOIN cleaned_olist.orders o
ON r.order_id = o.order_id
WHERE o.order_id IS NULL;

--products that don't have an english translation--
SELECT
    COUNT(*) AS untranslated_categories
FROM cleaned_olist.products p
LEFT JOIN cleaned_olist.product_category_name_translation t
ON p.product_category_name = t.product_category_name
WHERE p.product_category_name IS NOT NULL
AND t.product_category_name IS NULL;

SELECT
'customers' AS table_name,
(SELECT COUNT(*) FROM olist.customers) AS raw_rows,
(SELECT COUNT(*) FROM cleaned_olist.customers) AS clean_rows

UNION ALL

SELECT
'geolocation',
(SELECT COUNT(*) FROM olist.geolocation),
(SELECT COUNT(*) FROM cleaned_olist.geolocation)

UNION ALL

SELECT
'orders',
(SELECT COUNT(*) FROM olist.orders),
(SELECT COUNT(*) FROM cleaned_olist.orders)

UNION ALL

SELECT
'order_items',
(SELECT COUNT(*) FROM olist.order_items),
(SELECT COUNT(*) FROM cleaned_olist.order_items)

UNION ALL

SELECT
'order_payments',
(SELECT COUNT(*) FROM olist.order_payments),
(SELECT COUNT(*) FROM cleaned_olist.order_payments)

UNION ALL

SELECT
'order_reviews',
(SELECT COUNT(*) FROM olist.order_reviews),
(SELECT COUNT(*) FROM cleaned_olist.order_reviews)

UNION ALL

SELECT
'products',
(SELECT COUNT(*) FROM olist.products),
(SELECT COUNT(*) FROM cleaned_olist.products)

UNION ALL

SELECT
'sellers',
(SELECT COUNT(*) FROM olist.sellers),
(SELECT COUNT(*) FROM cleaned_olist.sellers)

UNION ALL

SELECT
'product_category_translation',
(SELECT COUNT(*) FROM olist.product_category_translation),
(SELECT COUNT(*) FROM cleaned_olist.product_category_name_translation);


SELECT
MIN(order_purchase_timestamp),
MAX(order_purchase_timestamp)
FROM cleaned_olist.orders;

SELECT
MIN(shipping_limit_date),
MAX(shipping_limit_date)
FROM cleaned_olist.order_items;