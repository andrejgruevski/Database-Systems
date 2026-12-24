/*
За секој студент се чува изведен атрибут „num_companies_2025“ кој го означува бројот на различни компании во кои студентот започнал пракса во 2025 година (датумот на почеток на праксата е во 2025 година).

Претпоставете дека атрибутот „num_companies_2025“ веќе постои во релацијата Student и дека неговите тековни вредности се точни.

Да се напише/ат соодветниот/те тригер/и за одржување на конзистентноста на атрибутот „num_companies_2025“ при додавање нови пракси.


*/

CREATE TRIGGER azhuriraj
AFTER INSERT ON Internship
FOR EACH ROW
WHEN strftime('%Y', NEW.start_date) = '2025'
BEGIN
    UPDATE Student
    SET num_companies_2025 = (
        SELECT COUNT(DISTINCT company_id)
        FROM Internship
        WHERE student_id = NEW.student_id
            AND strftime('%Y', start_Date) = '2025'
    )
    WHERE student_id = NEW.student_id;
END;