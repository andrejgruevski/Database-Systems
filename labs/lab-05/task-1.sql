/*
Да се прикажат идентификаторот, името, цената и количината на залиха на сите достапни производи чија цена е помеѓу 1.000 и 5.000 денари и чија количина на залиха е поголема од 10. 
Резултатите да бидат подредени според цената во опаѓачки редослед.
*/
SELECT product_id, name, price, stock
FROM PRODUCT
WHERE status = 'AVAILABLE'
    AND price BETWEEN 1000 and 5000
    AND stock > 10
ORDER BY price DESC;
