USE campus_dining;

START TRANSACTION;

-- Add a test supplier.
INSERT INTO SUPPLIER
    (Supplier_ID, Supplier_Name, Phone, Email)
VALUES
    (999, 'Test Supplier', NULL, NULL);

-- Confirm the test supplier exists.
SELECT *
FROM SUPPLIER
WHERE Supplier_ID = 999;

-- Delete the test supplier.
DELETE FROM SUPPLIER
WHERE Supplier_ID = 999;

-- Confirm the test supplier was deleted.
SELECT *
FROM SUPPLIER
WHERE Supplier_ID = 999;

COMMIT;