USE campus_dining;

INSERT INTO DELIVERY
    (Delivery_ID, Delivery_Date, Supplier_ID, Location_ID)
VALUES
    (101, '2026-11-20', 1, 1),
    (102, '2026-11-20', 2, 1),
    (103, '2026-11-21', 3, 2),
    (104, '2026-11-22', 1, 2),
    (105, '2026-11-23', 2, 3),
    (106, '2026-11-24', 3, 3);

SELECT *
FROM DELIVERY
ORDER BY Delivery_ID;