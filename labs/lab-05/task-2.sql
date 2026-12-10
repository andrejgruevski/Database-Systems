/*
За секој производ да се прикажат името на производот, името на категоријата, цената и количината на залиха. 
Да се прикажат и категориите кои немаат ниту еден производ.
*/
SELECT p.name AS product_name,
    c.name AS category_name,
    p.price,
    p.stock

FROM CATEGORY c
LEFT JOIN PRODUCT p
    ON c.category_id = p.category_id;
    