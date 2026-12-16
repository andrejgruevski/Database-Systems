/*
Да се напише DML израз со кој ќе се прикажат студентите што се примени на пракса во компанијата со најмногу огласи за пракса. Ако има повеќе такви компании, земете ги предвид сите. Секој студент треба да се прикаже само еднаш.

Колони: student_id, name

Подредете ги резултатите според student_id.
*/

SELECT DISTINCT s.student_id, s.name
FROM Student s
JOIN Application a ON s.student_id = a.student_id
JOIN Internship i ON a.internship_id = i.internship_id
WHERE a.status = 'ACCEPTED'
AND i.company_id IN (
    SELECT company_id
    FROM Internship
    GROUP BY company_id
    HAVING COUNT(*) = (
        SELECT COUNT(*)
        FROM Internship
        GROUP BY company_id
        ORDER BY COUNT(*) DESC
        LIMIT 1
    )
)
ORDER BY s.student_id;