USE campus_dining;

INSERT INTO SUPPLIER
    (Supplier_ID, Supplier_Name, Phone, Email)
VALUES
    (1, 'Campus Fresh Produce', '937-555-0101',
     'orders@campusfresh.example'),

    (2, 'Valley Dairy Supply', '937-555-0102',
     'sales@valleydairy.example'),

    (3, 'Midwest Pantry Supply', '937-555-0103',
     'orders@midwestpantry.example'),

    (4, 'Community Bakery Supply', '937-555-0104',
     NULL);

SELECT *
FROM SUPPLIER
ORDER BY Supplier_ID;