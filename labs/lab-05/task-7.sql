/*
За секоја категорија да се прикаже најскапиот производ. Доколку повеќе производи имаат иста максимална цена, да се прикажат сите.
*/
SELECT p.*, c.name AS category_name
FROM PRODUCT p
JOIN CATEGORY c
    ON p.category_id = c.category_id
WHERE p.price = (
    SELECT MAX(p2.price)
    FROM PRODUCT p2
    WHERE p2.category_id = p.category_id
);