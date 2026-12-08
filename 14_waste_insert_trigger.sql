USE campus_dining;

DELIMITER $$

CREATE TRIGGER trg_waste_before_insert
BEFORE INSERT ON WASTE_RECORD
FOR EACH ROW
BEGIN
    IF NEW.Quantity_Wasted IS NULL
       OR NEW.Quantity_Wasted <= 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT =
                'Waste quantity must be greater than zero.';
    END IF;

    UPDATE INVENTORY
    SET Quantity_On_Hand =
        Quantity_On_Hand - NEW.Quantity_Wasted
    WHERE Location_ID = NEW.Location_ID
      AND Item_ID = NEW.Item_ID
      AND Quantity_On_Hand >= NEW.Quantity_Wasted;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT =
                'Insufficient stock or inventory record does not exist.';
    END IF;
END$$

DELIMITER ;

SHOW TRIGGERS FROM campus_dining;