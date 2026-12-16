/*
Да се креира поглед (VIEW) со име Company_Rating, кој за секоја компанија ја прикажува просечната оценка на нејзините пракси. Во погледот треба да бидат само компаниите со барем 2 оценки.

Колони: company_id, name, review_count (број на оценки), avg_rating (просечна оценка, заокружена на две децимали)

Напишете ја само наредбата за креирање на погледот. Подредувањето го прави тестот.
*/

CREATE VIEW Company_Rating AS

SELECT c.company_id, c.name, COUNT(r.rating) AS review_count,
       ROUND(AVG(r.rating), 2) AS avg_rating
       
FROM Company c

JOIN Internship i ON c.company_id = i.company_id

JOIN Review r ON i.internship_id = r.internship_id

GROUP BY c.company_id, c.name

HAVING COUNT(r.rating) >= 2;