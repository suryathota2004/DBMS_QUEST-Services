USE campus_dining;

SELECT
    F.Item_ID,
    F.Item_Name,
    F.Unit,
    SUM(W.Quantity_Wasted) AS Total_Quantity_Wasted
FROM FOOD_ITEM AS F
JOIN WASTE_RECORD AS W
    ON F.Item_ID = W.Item_ID
GROUP BY
    F.Item_ID,
    F.Item_Name,
    F.Unit
HAVING SUM(W.Quantity_Wasted) > 1
ORDER BY Total_Quantity_Wasted DESC, F.Item_ID;