-- Loads the cleaned CSV files into the tables (PostgreSQL).
-- Run from the repository root:  psql -d ecommerce -f sql/02_load_data.sql
-- \copy reads the files from your computer, so the paths are relative to the repository root.
-- Each \copy must stay on one line: psql ends a backslash command at the line break.
-- Parent tables load first so the foreign keys are satisfied.

\copy location    FROM 'data/cleaned/location.csv'    WITH (FORMAT csv, HEADER true)
\copy customers   FROM 'data/cleaned/customers.csv'   WITH (FORMAT csv, HEADER true)
\copy products    FROM 'data/cleaned/products.csv'    WITH (FORMAT csv, HEADER true)
\copy orders      FROM 'data/cleaned/orders.csv'      WITH (FORMAT csv, HEADER true)
\copy order_items FROM 'data/cleaned/Order_items.csv' WITH (FORMAT csv, HEADER true)

-- Row counts should be: location 437, customers 693, products 1547, orders 1687, order_items 3312
SELECT 'location' AS table_name, COUNT(*) AS row_count FROM location
UNION ALL SELECT 'customers',   COUNT(*) FROM customers
UNION ALL SELECT 'products',    COUNT(*) FROM products
UNION ALL SELECT 'orders',      COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items;
