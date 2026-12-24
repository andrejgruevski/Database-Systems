/*
Да се напише DML израз со кој за секој ресторан ќе се прикаже јадењето со најголема доставена количина. Ако има повеќе такви јадења, прикажете ги сите.

Колони: restaurant_name, dish_name, total_quantity

Подредете ги резултатите според restaurant_name, а потоа според dish_name.
*/
SELECT c.customer_id, c.name, COUNT(*) AS delivered_count
FROM Customer c
JOIN Food_Order f ON c.customer_id = f.customer_id
WHERE f.status = 'DELIVERED'
GROUP BY c.customer_id, c.name
HAVING COUNT(*) >= 2
ORDER BY delivered_count DESC, c.customer_id;
