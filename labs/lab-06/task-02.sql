/*Да се напише DML израз со кој за секој оглас за пракса од компанија од Скопје (Skopje) ќе се прикажат насловот, името на компанијата и бројот на пријави. Да се прикажат и огласите без ниту една пријава (со број 0).

Колони: title, company_name, application_count (број на пријави)

Подредете ги резултатите според application_count во растечки редослед, а потоа според title.*/

SELECT i.title, c.name AS company_name, COUNT(a.student_id) AS application_count

FROM Internship i

JOIN Company c ON i.company_id = c.company_id

LEFT JOIN Application a ON i.internship_id = a.internship_id

WHERE c.city = 'Skopje'

GROUP BY i.internship_id, i.title, c.name

ORDER BY application_count ASC, i.title ASC;