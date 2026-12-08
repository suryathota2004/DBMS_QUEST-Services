USE campus_dining;

SELECT
    S.Supplier_ID,
    S.Supplier_Name
FROM SUPPLIER AS S
WHERE NOT EXISTS (
    SELECT *
    FROM DELIVERY AS D
    WHERE D.Supplier_ID = S.Supplier_ID
)
ORDER BY S.Supplier_ID;