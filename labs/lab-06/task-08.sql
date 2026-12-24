/*
Да се напише DML израз со кој ќе се прикажат корисниците што имаат барем една нарачка, а немаат оценето ниту еден ресторан.

Колони: customer_id, name

Подредете ги резултатите според customer_id.

Задачата мора да се реши со EXCEPT.

Да се креира поглед (VIEW) со име Restaurant_Revenue, во кој ќе бидат рестораните што имаат барем една доставена нарачка.

Колони: restaurant_id, name, order_count (број на доставени нарачки), revenue (вкупна заработка од доставените нарачки)

Напишете ја само наредбата за креирање. Подредувањето го прави тестот.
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
