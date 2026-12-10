/*
Да се прикажат сите купувачи кои имаат направено повеќе од три завршени нарачки
*/
SELECT c.*
FROM CUSTOMER c
JOIN ORDERS o
    ON c.customer_id = o.customer_id
WHERE o.status = 'COMPLETED'
GROUP BY c.customer_id
HAVING COUNT (o.order_id) > 3;