USE campus_dining;

DELIMITER $$

CREATE TRIGGER trg_delivery_item_after_insert
AFTER INSERT ON DELIVERY_ITEM
FOR EACH ROW
BEGIN
    DECLARE receiving_location INT;

    SELECT Location_ID
    INTO receiving_location
    FROM DELIVERY
    WHERE Delivery_ID = NEW.Delivery_ID;

    INSERT INTO INVENTORY
        (Location_ID, Item_ID,
         Quantity_On_Hand, Minimum_Stock)
    VALUES
        (receiving_location, NEW.Item_ID,
         NEW.Quantity_Received, 0)
    ON DUPLICATE KEY UPDATE
        Quantity_On_Hand =
            Quantity_On_Hand + NEW.Quantity_Received;
END$$

DELIMITER ;

SHOW TRIGGERS FROM campus_dining;