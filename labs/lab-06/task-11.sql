/*

Да се креира привремена табела (TEMP TABLE) со име Top_Customers, во која ќе бидат корисниците што потрошиле повеќе од 1000 на доставени нарачки.

Колони: customer_id, name, total_spent (вкупно потрошен износ)

Напишете ја само наредбата за креирање. Подредувањето го прави тестот.
*/



CREATE TEMP TABLE Top_Customers AS
SELECT c.customer_id, c.name,
       SUM(d.price * oi.quantity) AS total_spent
FROM Customer c
JOIN Food_Order f ON c.customer_id = f.customer_id
JOIN Order_Item oi ON f.order_id = oi.order_id
JOIN Dish d ON oi.dish_id = d.dish_id
WHERE f.status = 'DELIVERED'
GROUP BY c.customer_id, c.name
HAVING SUM(d.price * oi.quantity) > 1000;
