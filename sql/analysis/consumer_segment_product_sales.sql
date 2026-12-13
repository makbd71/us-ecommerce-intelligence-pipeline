-- Top-selling products in the Consumer segment, by units sold.

SELECT  c.segment,
        oi.product_id,
        p.product_name,
        SUM(oi.sales)    AS total_sales,
        SUM(oi.quantity) AS total_quantity
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON p.product_id = oi.product_id
WHERE c.segment = 'Consumer'
GROUP BY c.segment, oi.product_id, p.product_name
ORDER BY total_quantity DESC
LIMIT 10;
