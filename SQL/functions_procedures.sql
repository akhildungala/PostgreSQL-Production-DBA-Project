CREATE OR REPLACE FUNCTION ecommerce.calculate_order_total(p_order_id INT)
RETURNS NUMERIC AS
$$
DECLARE
    total NUMERIC(12,2);
BEGIN
    SELECT SUM(quantity * price_per_unit)
    INTO total
    FROM ecommerce.order_items
    WHERE order_id = p_order_id;

    RETURN COALESCE(total, 0);
END;
$$ LANGUAGE plpgsql;

SELECT ecommerce.calculate_order_total(100);

CREATE OR REPLACE PROCEDURE ecommerce.update_order_total(p_order_id INT)
LANGUAGE plpgsql
AS
$$
BEGIN
    UPDATE ecommerce.orders
    SET total_amount = ecommerce.calculate_order_total(p_order_id)
    WHERE order_id = p_order_id;
END;
$$;

CALL ecommerce.update_order_total(100);
