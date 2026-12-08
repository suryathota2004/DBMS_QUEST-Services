USE campus_dining;

CREATE TABLE WASTE_RECORD (
    Waste_ID INT PRIMARY KEY,
    Waste_Date DATE NOT NULL,
    Location_ID INT NOT NULL,
    Item_ID INT NOT NULL,
    Quantity_Wasted DECIMAL(10,3) NOT NULL,
    Reason VARCHAR(200) NOT NULL,

    CONSTRAINT fk_waste_inventory
        FOREIGN KEY (Location_ID, Item_ID)
        REFERENCES INVENTORY(Location_ID, Item_ID),

    CONSTRAINT chk_waste_quantity
        CHECK (Quantity_Wasted > 0)
);

DESCRIBE WASTE_RECORD;

SHOW TABLES;