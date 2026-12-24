/*
Да се напише DML израз со кој ќе се прикажат корисниците што имаат барем 2 доставени нарачки.

Колони: customer_id, name, delivered_count (број на доставени нарачки)

Подредете ги резултатите според delivered_count во опаѓачки редослед, а потоа според customer_id.

*/
SELECT c.customer_id, c.name, COUNT(*) AS delivered_count
FROM Customer c
JOIN Food_Order f ON c.customer_id = f.customer_id
WHERE f.status = 'DELIVERED'
GROUP BY c.customer_id, c.name
HAVING COUNT(*) >= 2
ORDER BY delivered_count DESC, c.customer_id;
