USE campus_dining;

INSERT INTO DINING_LOCATION
    (Location_ID, Location_Name)
VALUES
    (1, 'Raider Mart'),
    (2, 'Union Market'),
    (3, 'Hangar');

SELECT *
FROM DINING_LOCATION
ORDER BY Location_ID;