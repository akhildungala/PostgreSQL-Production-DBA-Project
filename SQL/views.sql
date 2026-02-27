CREATE OR REPLACE VIEW ecommerce.order_summary AS
SELECT 
    o.order_id,
    u.full_name,
    o.order_date,
    o.order_status,
    o.total_amount
FROM ecommerce.orders o
JOIN ecommerce.users u
ON o.user_id = u.user_id;

SELECT * FROM ecommerce.order_summary LIMIT 10;

CREATE MATERIALIZED VIEW ecommerce.monthly_sales AS
SELECT 
    DATE_TRUNC('month', order_date) AS month,
    SUM(total_amount) AS total_sales
FROM ecommerce.orders
GROUP BY month;

REFRESH MATERIALIZED VIEW ecommerce.monthly_sales;
