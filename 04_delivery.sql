USE campus_dining;

CREATE TABLE DELIVERY (
    Delivery_ID INT PRIMARY KEY,
    Delivery_Date DATE NOT NULL,
    Supplier_ID INT NOT NULL,
    Location_ID INT NOT NULL,

    CONSTRAINT fk_delivery_supplier
        FOREIGN KEY (Supplier_ID)
        REFERENCES SUPPLIER(Supplier_ID),

    CONSTRAINT fk_delivery_location
        FOREIGN KEY (Location_ID)
        REFERENCES DINING_LOCATION(Location_ID)
);

DESCRIBE DELIVERY;