USE campus_dining;

SELECT
    F.Item_ID,
    F.Item_Name,
    F.Category,
    F.Unit
FROM FOOD_ITEM AS F
LEFT JOIN DELIVERY_ITEM AS DI
    ON F.Item_ID = DI.Item_ID
WHERE DI.Delivery_ID IS NULL
ORDER BY F.Item_ID;