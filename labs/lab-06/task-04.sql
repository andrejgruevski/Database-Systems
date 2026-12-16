/*
Да се креира привремена табела (TEMP TABLE) со име Top_Students, во која ќе бидат студентите што имаат барем 3 вештини.

Колони: student_id, name, skill_count (број на вештини), avg_level (просечно ниво, заокружено на две децимали)

Напишете ја само наредбата за креирање на табелата. Подредувањето го прави тестот.
*/
CREATE TEMP TABLE Top_Students AS

SELECT s.student_id, s.name, COUNT(ss.skill_id) AS skill_count,
    ROUND(AVG(ss.level), 2) AS avg_level

FROM Student s

JOIN Student_Skill ss ON s.student_id = ss.student_id

GROUP BY s.student_id, s.name

HAVING COUNT(ss.skill_id) >= 3