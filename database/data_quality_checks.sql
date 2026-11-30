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
    MIN(product_name_lenght) AS min_name_length,
    MAX(product_name_lenght) AS max_name_length,
    MIN(product_description_lenght) AS min_description_length,
    MAX(product_description_lenght) AS max_description_length
FROM products;

SELECT
    MIN(product_weight_g) AS minimum_weight,
    MAX(product_weight_g) AS maximum_weight,
    AVG(product_weight_g) AS average_weight
FROM products;

SELECT
    MIN(product_length_cm) AS minimum_length,
    MAX(product_length_cm) AS maximum_length,
    MIN(product_height_cm) AS minimum_height,
    MAX(product_height_cm) AS maximum_height,
    MIN(product_width_cm) AS minimum_width,
    MAX(product_width_cm) AS maximum_width
FROM products;

SELECT
    COUNT(DISTINCT product_id) AS unique_products,
    COUNT(DISTINCT product_category_name) AS unique_categories
FROM products;

SELECT DISTINCT product_category_name
FROM products
ORDER BY product_category_name;

SELECT
    product_category_name,
    COUNT(*) AS product_count
FROM products
GROUP BY product_category_name
ORDER BY product_count DESC;

SELECT
    COUNT(*) AS missing_categories
FROM products
WHERE product_category_name IS NULL;

SELECT
    COUNT(*) AS blank_categories
FROM products
WHERE TRIM(product_category_name) = '';

SELECT
    COUNT(*) AS products_without_dimensions
FROM products
WHERE product_weight_g IS NULL
   OR product_length_cm IS NULL
   OR product_height_cm IS NULL
   OR product_width_cm IS NULL;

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

SELECT DISTINCT seller_city
FROM sellers
ORDER BY seller_city
LIMIT 50;

SELECT
    MIN(LENGTH(seller_zip_code_prefix::TEXT)) AS min_zip_length,
    MAX(LENGTH(seller_zip_code_prefix::TEXT)) AS max_zip_length
FROM sellers;

SELECT
    seller_city,
    seller_state,
    seller_zip_code_prefix,
    COUNT(*) AS sellers
FROM sellers
GROUP BY seller_city, seller_state, seller_zip_code_prefix
HAVING COUNT(*) > 1
ORDER BY sellers DESC;

SELECT COUNT(DISTINCT seller_id) AS unique_sellers FROM sellers;

--PRODUCTS CATEGORIES--
SELECT *
FROM product_category_name_translation
LIMIT 10;

SELECT COUNT(*) AS total_rows
FROM product_category_name_translation;

SELECT
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_name = 'product_category_name_translation';

SELECT
    product_category_name,
    COUNT(*) AS duplicate_count
FROM product_category_name_translation
GROUP BY product_category_name
HAVING COUNT(*) > 1;

SELECT
    COUNT(*) FILTER (WHERE product_category_name IS NULL) AS category_nulls,
    COUNT(*) FILTER (WHERE product_category_name_english IS NULL) AS english_category_nulls
FROM product_category_name_translation;

SELECT
    COUNT(*) FILTER (WHERE TRIM(product_category_name) = '') AS blank_category,
    COUNT(*) FILTER (WHERE TRIM(product_category_name_english) = '') AS blank_english_category
FROM product_category_name_translation;

SELECT
    COUNT(DISTINCT product_category_name) AS unique_portuguese_categories,
    COUNT(DISTINCT product_category_name_english) AS unique_english_categories
FROM product_category_name_translation;

SELECT DISTINCT product_category_name
FROM product_category_name_translation
ORDER BY product_category_name;

SELECT DISTINCT product_category_name_english
FROM product_category_name_translation
ORDER BY product_category_name_english;

SELECT
    product_category_name_english,
    COUNT(*) AS category_count
FROM product_category_name_translation
GROUP BY product_category_name_english
ORDER BY category_count DESC;

SELECT
    COUNT(*) AS unmatched_categories
FROM product_category_name_translation
WHERE product_category_name_english IS NULL;