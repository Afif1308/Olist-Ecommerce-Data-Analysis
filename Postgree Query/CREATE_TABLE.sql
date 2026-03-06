CREATE TABLE olist_master_final (
    order_id VARCHAR(100),
    order_purchase_timestamp TIMESTAMP,
    customer_city VARCHAR(100),
    customer_state VARCHAR(10),
    product_category_name VARCHAR(255),
    price NUMERIC,
    freight_value NUMERIC,
    total_order_value NUMERIC
);