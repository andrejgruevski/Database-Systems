/*
За сите успешно доставени нарачки да се прикажат идентификаторот на нарачката, 
името на купувачот, името на доставувачот, името на компанијата за достава и датумот на доставата.
*/
SELECT o.order_id,
       c.full_name AS customer_name,
       co.full_name AS courier_name,
       dc.name AS company_name,
       d.delivery_date
FROM ORDERS o
JOIN CUSTOMER c ON o.customer_id = c.customer_id
JOIN DELIVERY d ON o.order_id = d.order_id
JOIN COURIER co ON d.courier_id = co.courier_id
JOIN DELIVERY_COMPANY dc ON co.company_id = dc.company_id
WHERE d.delivery_status = 'SUCCESSFUL'
ORDER BY o.order_id;