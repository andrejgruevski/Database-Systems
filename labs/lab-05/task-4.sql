/*
Да се прикажат сите производи кои биле нарачани најмалку еднаш, но немаат добиено ниту една рецензија.
*/
SELECT p.*
FROM PRODUCT p
WHERE EXISTS (
    SELECT 1
    FROM ORDER_ITEM oi
    WHERE oi.product_id = P.product_id
)

AND NOT EXISTS (
    SELECT 1
    FROM REVIEW r
    WHERE r.product_id = p.product_id
)