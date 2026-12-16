/*
Да се напише DML израз со кој за секој оглас за пракса ќе се прикажат студентите што ги имаат сите вештини потребни за тој оглас. Нивото на вештината не е важно. Огласите за кои не е наведена ниту една вештина не се прикажуваат.

Колони: internship_id, title, student_id, name

Подредете ги резултатите според internship_id, а потоа според student_id.
*/

SELECT i.internship_id, i.title, s.student_id, s.name
FROM Internship i
JOIN Internship_Skill isk ON i.internship_id = isk.internship_id
JOIN Student_Skill ss ON isk.skill_id = ss.skill_id
JOIN Student s ON ss.student_id = s.student_id
GROUP BY i.internship_id, i.title, s.student_id, s.name
HAVING COUNT(*) = (
    SELECT COUNT(*)
    FROM Internship_Skill
    WHERE internship_id = i.internship_id
)
ORDER BY i.internship_id, s.student_id;