-- ===============================================
-- 01_Functions.sql
-- Function: calculate_order_total(order_id INT)
-- Purpose: Calculate and return the total price of an order
-- ===============================================

CREATE OR REPLACE FUNCTION calculate_order_total(order_id INT)
RETURNS NUMERIC AS $$
DECLARE
    total NUMERIC := 0;
BEGIN
    -- Sum up (UnitPrice * Quantity * (1 - Discount)) for the given order
    SELECT SUM(UnitPrice * Quantity * (1 - Discount))
    INTO total
    FROM OrderDetails
    WHERE OrderID = order_id;

    -- If no rows found, return 0
    IF total IS NULL THEN
        total := 0;
    END IF;

    RETURN total;
END;
$$ LANGUAGE plpgsql;

-- TEST CASE
-- Calculate total for order 5
SELECT calculate_order_total(5);
