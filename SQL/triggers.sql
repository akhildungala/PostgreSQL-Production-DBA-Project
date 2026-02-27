CREATE OR REPLACE FUNCTION ecommerce.log_order_update()
RETURNS TRIGGER AS
$$
BEGIN
    INSERT INTO ecommerce.audit_log(table_name, operation)
    VALUES ('orders', TG_OP);

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_orders_update
AFTER UPDATE ON ecommerce.orders
FOR EACH ROW
EXECUTE FUNCTION ecommerce.log_order_update();

UPDATE ecommerce.orders
SET order_status = 'COMPLETED'
WHERE order_id = 10;

SELECT * FROM ecommerce.audit_log;

