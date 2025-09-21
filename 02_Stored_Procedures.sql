-- ===============================================
-- 02_Stored_Procedures.sql
-- Procedure: update_stock(product_id INT, quantity INT)
-- Purpose: Update UnitsInStock for a given product
-- ===============================================

CREATE OR REPLACE PROCEDURE update_stock(product_id INT, quantity INT)
LANGUAGE plpgsql
AS $$
BEGIN
    -- Update UnitsInStock
    UPDATE Products
    SET UnitsInStock = UnitsInStock + quantity
    WHERE ProductID = product_id;

    -- Raise a notice for debugging
    RAISE NOTICE 'Stock updated for ProductID %, Quantity Change: %', product_id, quantity;
END;
$$;

-- TEST CASE
-- Add 50 units to ProductID = 11
CALL update_stock(11, 50);
