USE campus_dining;

-- Record normal usage of 10 kg of tomatoes.
UPDATE INVENTORY
SET Quantity_On_Hand = Quantity_On_Hand - 10.000
WHERE Location_ID = 1
  AND Item_ID = 5
  AND Quantity_On_Hand >= 10.000;

-- Display the updated stock.
SELECT
    L.Location_Name,
    F.Item_Name,
    F.Unit,
    I.Quantity_On_Hand,
    I.Minimum_Stock
FROM INVENTORY AS I
JOIN DINING_LOCATION AS L
    ON I.Location_ID = L.Location_ID
JOIN FOOD_ITEM AS F
    ON I.Item_ID = F.Item_ID
WHERE I.Location_ID = 1
  AND I.Item_ID = 5;