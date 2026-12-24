/*
Да се напише DML израз со кој ќе се прикажат корисниците што имаат барем една нарачка, а немаат оценето ниту еден ресторан.

Колони: customer_id, name

Подредете ги резултатите според customer_id.

Задачата мора да се реши со EXCEPT.

*/

SELECT c.customer_id AS customer_id, c.name AS name
FROM Customer c
JOIN Food_Order f ON c.customer_id = f.customer_id

EXCEPT

SELECT c.customer_id, c.name
FROM Customer c
JOIN Review r ON c.customer_id = r.customer_id
ORDER BY customer_id;
