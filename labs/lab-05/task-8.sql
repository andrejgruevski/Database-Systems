/*
Да се прикажат сите купувачи кои купиле производ преку завршена нарачка и по датумот на нарачката оставиле рецензија за истиот производ со оценка помала од 3.
*/

SELECT c.customer_id, c.full_name
FROM CUSTOMER c
JOIN ORDERS o
    ON c.customer_id = o.customer_id
JOIN ORDER_ITEM oi
    ON o.order_id = oi.order_id
JOIN REVIEW r
    ON c.customer_id = r.customer_id
    AND oi.product_id = r.product_id
WHERE o.status = 'COMPLETED'
    AND r.review_date > o.order_date
    AND r.rating < 3;