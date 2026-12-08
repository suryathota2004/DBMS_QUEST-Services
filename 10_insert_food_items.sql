USE campus_dining;

INSERT INTO FOOD_ITEM
    (Item_ID, Item_Name, Category, Unit)
VALUES
    (1, 'Rice', 'Grains', 'kg'),
    (2, 'Pasta', 'Grains', 'kg'),
    (3, 'Milk', 'Dairy', 'liter'),
    (4, 'Cheese', 'Dairy', 'kg'),
    (5, 'Tomato', 'Vegetables', 'kg'),
    (6, 'Lettuce', 'Vegetables', 'kg'),
    (7, 'Bread Loaf', 'Bakery', 'piece'),
    (8, 'Cooking Oil', 'Pantry', 'liter');

SELECT *
FROM FOOD_ITEM
ORDER BY Item_ID;