USE campus_dining;

CREATE TABLE DELIVERY_ITEM (
    Delivery_ID INT NOT NULL,
    Item_ID INT NOT NULL,
    Quantity_Received DECIMAL(10,3) NOT NULL,
    Unit_Cost DECIMAL(10,2) NOT NULL,

    PRIMARY KEY (Delivery_ID, Item_ID),

    CONSTRAINT fk_delivery_item_delivery
        FOREIGN KEY (Delivery_ID)
        REFERENCES DELIVERY(Delivery_ID),

    CONSTRAINT fk_delivery_item_food
        FOREIGN KEY (Item_ID)
        REFERENCES FOOD_ITEM(Item_ID),

    CONSTRAINT chk_received_quantity
        CHECK (Quantity_Received > 0),

    CONSTRAINT chk_unit_cost
        CHECK (Unit_Cost >= 0)
);

DESCRIBE DELIVERY_ITEM;