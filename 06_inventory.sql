USE campus_dining;

CREATE TABLE INVENTORY (
    Location_ID INT NOT NULL,
    Item_ID INT NOT NULL,
    Quantity_On_Hand DECIMAL(10,3) NOT NULL DEFAULT 0,
    Minimum_Stock DECIMAL(10,3) NOT NULL DEFAULT 0,

    PRIMARY KEY (Location_ID, Item_ID),

    CONSTRAINT fk_inventory_location
        FOREIGN KEY (Location_ID)
        REFERENCES DINING_LOCATION(Location_ID),

    CONSTRAINT fk_inventory_item
        FOREIGN KEY (Item_ID)
        REFERENCES FOOD_ITEM(Item_ID),

    CONSTRAINT chk_inventory_quantity
        CHECK (Quantity_On_Hand >= 0),

    CONSTRAINT chk_minimum_stock
        CHECK (Minimum_Stock >= 0)
);

DESCRIBE INVENTORY;