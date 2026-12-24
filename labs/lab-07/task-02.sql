/*
Да се напише/ат соодветниот/те тригер/и за одржување на референцијалниот интегритет на релацијата „Project“ ако треба да важат следните барања:

Не сакаме да чуваме проекти од одржувања на хакатони (Held_Hackathon) кои се избришани од системот. Кога ќе се избрише одржување на хакатон, треба да се избришат и сите проекти од тоа одржување.
Сакаме да ги чуваме проектите на студенти кои се избришани од системот. Кога ќе се избрише студент, во неговите проекти, наместо идентификаторот на студентот (student_id), треба да се постави вредноста -1.
*/

CREATE TRIGGER brishi
BEFORE DELETE ON Held_Hackathon
FOR EACH ROW
BEGIN
    DELETE FROM Project
    WHERE hackathon_id = OLD.hackathon_id
        AND date = OLD.date;
END;

CREATE TRIGGER prormeni
BEFORE DELETE ON Student
FOR EACH ROW
BEGIN
    UPDATE Project
    SET student_id = -1
    WHERE student_id = OLD.student_id;
END;
