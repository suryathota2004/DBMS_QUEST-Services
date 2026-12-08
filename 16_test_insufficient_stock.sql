USE campus_dining;

-- Raider Mart currently has 18 kg of tomatoes.
SELECT Location_ID, Item_ID, Quantity_On_Hand
FROM INVENTORY
WHERE Location_ID = 1 AND Item_ID = 5;

-- Attempt to record 100 kg of waste.
-- This should fail because only 18 kg is available.
INSERT INTO WASTE_RECORD
    (Waste_ID, Waste_Date, Location_ID,
     Item_ID, Quantity_Wasted, Reason)
VALUES
    (9999, '2026-11-28', 1,
     5, 100.000, 'Insufficient stock test');

-- Verify that stock remains unchanged.
SELECT Location_ID, Item_ID, Quantity_On_Hand
FROM INVENTORY
WHERE Location_ID = 1 AND Item_ID = 5;

-- Verify that the rejected waste record was not saved.
SELECT *
FROM WASTE_RECORD
WHERE Waste_ID = 9999;