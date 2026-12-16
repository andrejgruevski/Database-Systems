/*
Да се напише DML израз со кој ќе се прикажат студентите што имаат барем 2 одбиени пријави.

Колони: student_id, name, rejected_count (број на одбиени пријави)

Подредете ги резултатите според rejected_count во опаѓачки редослед, а потоа според student_id.
*/
SELECT s.student_id, s.name, COUNT(*) AS rejected_count

FROM Student s

JOIN Application a on s.student_id = a.student_id

WHERE a.status = 'REJECTED'

GROUP BY s.student_id, s.name

HAVING COUNT(*) >= 2

ORDER BY rejected_count DESC, s.student_id;