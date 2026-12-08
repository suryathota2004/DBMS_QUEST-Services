USE campus_dining;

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
ORDER BY L.Location_Name, F.Item_Name;