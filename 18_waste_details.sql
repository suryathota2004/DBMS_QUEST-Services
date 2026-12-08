USE campus_dining;

SELECT
    W.Waste_ID,
    W.Waste_Date,
    L.Location_Name,
    F.Item_Name,
    W.Quantity_Wasted,
    F.Unit,
    W.Reason
FROM WASTE_RECORD AS W
JOIN DINING_LOCATION AS L
    ON W.Location_ID = L.Location_ID
JOIN FOOD_ITEM AS F
    ON W.Item_ID = F.Item_ID
ORDER BY W.Waste_Date, W.Waste_ID;