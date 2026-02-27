CREATE INDEX idx_orders_user_id
ON ecommerce.orders(user_id);

CREATE INDEX idx_orders_user_status
ON ecommerce.orders(user_id, order_status);

EXPLAIN ANALYZE
SELECT o.order_id, u.full_name, o.total_amount
FROM ecommerce.orders o
JOIN ecommerce.users u
ON o.user_id = u.user_id
WHERE o.total_amount > 3000;

CREATE INDEX idx_orders_user_fk
ON ecommerce.orders(user_id);

CREATE INDEX idx_order_items_order_fk
ON ecommerce.order_items(order_id);

CREATE INDEX idx_order_items_product_fk
ON ecommerce.order_items(product_id);

CREATE INDEX idx_orders_completed
ON ecommerce.orders(user_id)
WHERE order_status = 'COMPLETED';

EXPLAIN ANALYZE
SELECT *
FROM ecommerce.orders
WHERE user_id = 2500
AND order_status = 'COMPLETED';

EXPLAIN ANALYZE
SELECT o.order_id, u.full_name, o.total_amount
FROM ecommerce.orders o
JOIN ecommerce.users u
ON o.user_id = u.user_id;