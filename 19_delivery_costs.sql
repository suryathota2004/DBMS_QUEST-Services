USE campus_dining;

SELECT
    D.Delivery_ID,
    D.Delivery_Date,
    S.Supplier_Name,
    L.Location_Name,
    SUM(DI.Quantity_Received * DI.Unit_Cost)
        AS Total_Delivery_Cost
FROM DELIVERY AS D
JOIN SUPPLIER AS S
    ON D.Supplier_ID = S.Supplier_ID
JOIN DINING_LOCATION AS L
    ON D.Location_ID = L.Location_ID
JOIN DELIVERY_ITEM AS DI
    ON D.Delivery_ID = DI.Delivery_ID
GROUP BY
    D.Delivery_ID,
    D.Delivery_Date,
    S.Supplier_Name,
    L.Location_Name
ORDER BY D.Delivery_ID;