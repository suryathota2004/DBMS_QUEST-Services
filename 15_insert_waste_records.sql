USE campus_dining;

INSERT INTO WASTE_RECORD
    (Waste_ID, Waste_Date, Location_ID, Item_ID,
     Quantity_Wasted, Reason)
VALUES
    (1001, '2026-11-25', 1, 5, 2.000,
     'Spoilage'),

    (1002, '2026-11-25', 1, 6, 1.500,
     'Preparation waste'),

    (1003, '2026-11-26', 2, 5, 3.000,
     'Spoilage'),

    (1004, '2026-11-26', 2, 1, 1.000,
     'Accidental spillage'),

    (1005, '2026-11-27', 3, 3, 2.000,
     'Expired milk'),

    (1006, '2026-11-27', 3, 4, 0.500,
     'Preparation waste');

SELECT *
FROM WASTE_RECORD
ORDER BY Waste_ID;

SELECT *
FROM INVENTORY
ORDER BY Location_ID, Item_ID;