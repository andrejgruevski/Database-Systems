/*
Да се напише/ат соодветниот/те тригер/и за одржување на референцијалниот интегритет на релацијата „Project“ ако треба да важат следните барања:

Не сакаме да чуваме проекти на студенти кои се избришани од системот. Кога ќе се избрише студент, треба да се избришат и сите негови проекти.
Сакаме да ги чуваме проектите изработени за компании кои се избришани од системот. Кога ќе се избрише компанија, во нејзините проекти, наместо идентификаторот на компанијата (company_id), треба да се постави вредноста -1.
*/
CREATE TRIGGER brishi
BEFORE DELETE ON Student
FOR EACH ROW
BEGIN
    DELETE FROM Project
    WHERE student_id = OLD.student_id;
END;

CREATE TRIGGER prormeni
BEFORE DELETE ON Company
FOR EACH ROW
BEGIN
    UPDATE Project
    SET company_id = -1
    WHERE company_id = OLD.company_id;
END;
