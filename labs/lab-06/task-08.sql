/*
Да се напише DML израз со кој за секој ресторан ќе се прикаже јадењето со најголема доставена количина. Ако има повеќе такви јадења, прикажете ги сите.

Колони: restaurant_name, dish_name, total_quantity

Подредете ги резултатите според restaurant_name, а потоа според dish_name.

*/

WITH Dish_Quantity AS (
    SELECT d.restaurant_id, d.dish_id, d.name,
           SUM(oi.quantity) AS total_quantity
    FROM Dish d
    JOIN Order_Item oi ON d.dish_id = oi.dish_id
    JOIN Food_Order f ON oi.order_id = f.order_id
    WHERE f.status = 'DELIVERED'
    GROUP BY d.restaurant_id, d.dish_id, d.name
)
SELECT r.name AS restaurant_name, dq.name AS dish_name,
       dq.total_quantity
FROM Dish_Quantity dq
JOIN Restaurant r ON dq.restaurant_id = r.restaurant_id
WHERE dq.total_quantity = (
    SELECT MAX(dq2.total_quantity)
    FROM Dish_Quantity dq2
    WHERE dq2.restaurant_id = dq.restaurant_id
)
ORDER BY restaurant_name, dish_name;
