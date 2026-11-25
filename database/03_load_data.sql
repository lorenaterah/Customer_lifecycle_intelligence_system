SET search_path TO olist;

-- 1. Customers
\copy customers FROM 'C:/Users/USER/Desktop/Customer_lifecycle_intelligence_system/data/raw/olist_customers_dataset.csv' DELIMITER ',' CSV HEADER;

-- 2. Sellers
\copy sellers FROM 'C:/Users/USER/Desktop/Customer_lifecycle_intelligence_system/data/raw/olist_sellers_dataset.csv' DELIMITER ',' CSV HEADER;

-- 3. Products
\copy products FROM 'C:/Users/USER/Desktop/Customer_lifecycle_intelligence_system/data/raw/olist_products_dataset.csv' DELIMITER ',' CSV HEADER;

-- 4. Orders
\copy orders FROM 'C:/Users/USER/Desktop/Customer_lifecycle_intelligence_system/data/raw/olist_orders_dataset.csv' DELIMITER ',' CSV HEADER;

-- 5. Order Items
\copy order_items FROM 'C:/Users/USER/Desktop/Customer_lifecycle_intelligence_system/data/raw/olist_order_items_dataset.csv' DELIMITER ',' CSV HEADER;

-- 6. Order Payments
\copy order_payments FROM 'C:/Users/USER/Desktop/Customer_lifecycle_intelligence_system/data/raw/olist_order_payments_dataset.csv' DELIMITER ',' CSV HEADER;

-- 7. Order Reviews
 \copy order_reviews FROM 'C:\Users\USER\Desktop\Customer_lifecycle_intelligence_system\data\raw\olist_order_reviews_dataset.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

-- 8. Product Category Translation
\copy product_category_translation FROM 'C:/Users/USER/Desktop/Customer_lifecycle_intelligence_system/data/raw/product_category_name_translation.csv' DELIMITER ',' CSV HEADER;

-- 9. Geolocation
\copy geolocation FROM 'C:/Users/USER/Desktop/Customer_lifecycle_intelligence_system/data/raw/olist_geolocation_dataset.csv' DELIMITER ',' CSV HEADER;