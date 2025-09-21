-- ===============================================
-- 04_Cursors.sql
-- Task: Use a cursor to iterate through Orders and calculate totals
-- ===============================================

DO $$
DECLARE
    -- Declare cursor for iterating orders
    order_cursor CURSOR FOR SELECT OrderID FROM Orders WHERE OrderID <= 20;
    current_order RECORD;
    total NUMERIC;
BEGIN
    -- Open cursor
    OPEN order_cursor;

    LOOP
        FETCH order_cursor INTO current_order;
        EXIT WHEN NOT FOUND;

        -- Call previously created function
        total := calculate_order_total(current_order.OrderID);

        -- Display results
        RAISE NOTICE 'OrderID: %, Total: %', current_order.OrderID, total;
    END LOOP;

    -- Close cursor
    CLOSE order_cursor;
END;
$$;
