/*
Да се прикажат сите производи чија цена е поголема од просечната цена на производите кои припаѓаат на истата категорија.
*/
SELECT p.*
FROM PRODUCT p
WHERE p.price > (
    SELECT AVG(p2.price)
    FROM PRODUCT p2
    WHERE p2.category_id = p.category_id
);