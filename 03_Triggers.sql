-- ===============================================
-- 03_Triggers.sql
-- Trigger: log_price_update
-- Purpose: Log whenever UnitPrice is updated in Products
-- ===============================================

-- Step 1: Create log table
CREATE TABLE IF NOT EXISTS price_update_log (
    log_id SERIAL PRIMARY KEY,
    product_id INT NOT NULL,
    old_price NUMERIC NOT NULL,
    new_price NUMERIC NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Step 2: Create function for trigger
CREATE OR REPLACE FUNCTION log_price_update_func()
RETURNS TRIGGER AS $$
BEGIN
    -- Insert old and new values into log table
    INSERT INTO price_update_log (product_id, old_price, new_price)
    VALUES (OLD.ProductID, OLD.UnitPrice, NEW.UnitPrice);
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Step 3: Create trigger
CREATE TRIGGER log_price_update
AFTER UPDATE OF UnitPrice ON Products
FOR EACH ROW
WHEN (OLD.UnitPrice IS DISTINCT FROM NEW.UnitPrice)
EXECUTE FUNCTION log_price_update_func();

-- TEST CASE
-- Update product price (ProductID = 11)
UPDATE Products SET UnitPrice = UnitPrice + 5 WHERE ProductID = 11;

-- Check log
SELECT * FROM price_update_log ORDER BY updated_at DESC;
