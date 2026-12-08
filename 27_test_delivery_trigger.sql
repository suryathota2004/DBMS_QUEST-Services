USE campus_dining;

START TRANSACTION;

-- Test delivery to Raider Mart.
INSERT INTO DELIVERY
    (Delivery_ID, Delivery_Date, Supplier_ID, Location_ID)
VALUES
    (999, '2026-11-28', 1, 1);

-- Receive 5 kg of tomatoes.
INSERT INTO DELIVERY_ITEM
    (Delivery_ID, Item_ID, Quantity_Received, Unit_Cost)
VALUES
    (999, 5, 5.000, 2.50);

-- The trigger should increase stock from 8 to 13 kg.
SELECT Location_ID, Item_ID, Quantity_On_Hand
FROM INVENTORY
WHERE Location_ID = 1 AND Item_ID = 5;

-- Undo the test delivery and its inventory increase.
ROLLBACK;

-- Stock should return to 8 kg.
SELECT Location_ID, Item_ID, Quantity_On_Hand
FROM INVENTORY
WHERE Location_ID = 1 AND Item_ID = 5;

-- The test delivery should no longer exist.
SELECT *
FROM DELIVERY
WHERE Delivery_ID = 999;