-- Creates the five tables for the US e-commerce data (PostgreSQL).
-- Run from the repository root:  psql -d ecommerce -f sql/01_create_tables.sql

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS location;

CREATE TABLE location (
    postal_code VARCHAR(5) PRIMARY KEY,   -- text, so codes like 02169 keep their leading zero
    country     VARCHAR(50),
    city        VARCHAR(50),
    state       VARCHAR(50),
    region      VARCHAR(20)
);

CREATE TABLE customers (
    customer_id VARCHAR(20) PRIMARY KEY,
    segment     VARCHAR(20)
);

CREATE TABLE products (
    product_id   VARCHAR(20) PRIMARY KEY,
    category     VARCHAR(30),
    sub_category VARCHAR(30),
    product_name VARCHAR(200)
);

CREATE TABLE orders (
    order_id    VARCHAR(20) PRIMARY KEY,
    order_date  DATE,
    ship_mode   VARCHAR(20),
    customer_id VARCHAR(20) REFERENCES customers (customer_id),
    postal_code VARCHAR(5)  REFERENCES location (postal_code),
    order_month INTEGER
);

CREATE TABLE order_items (
    row_id         INTEGER PRIMARY KEY,
    order_id       VARCHAR(20) REFERENCES orders (order_id),
    product_id     VARCHAR(20) REFERENCES products (product_id),
    sales          NUMERIC(12,4),
    quantity       INTEGER,
    discount       NUMERIC(4,2),
    profit         NUMERIC(12,4),
    profit_margin  NUMERIC,           -- profit / sales
    is_loss        BOOLEAN,           -- profit < 0
    sales_per_unit NUMERIC            -- sales / quantity
);
