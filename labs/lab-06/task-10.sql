/*
Да се креира поглед (VIEW) со име Restaurant_Revenue, во кој ќе бидат рестораните што имаат барем една доставена нарачка.

Колони: restaurant_id, name, order_count (број на доставени нарачки), revenue (вкупна заработка од доставените нарачки)

Напишете ја само наредбата за креирање. Подредувањето го прави тестот.

*/

CREATE VIEW Restaurant_Revenue AS
SELECT r.restaurant_id, r.name,
       COUNT(DISTINCT f.order_id) AS order_count,
       SUM(d.price * oi.quantity) AS revenue
FROM Restaurant r
JOIN Dish d ON r.restaurant_id = d.restaurant_id
JOIN Order_Item oi ON d.dish_id = oi.dish_id
JOIN Food_Order f ON oi.order_id = f.order_id
WHERE f.status = 'DELIVERED'
GROUP BY r.restaurant_id, r.name;
