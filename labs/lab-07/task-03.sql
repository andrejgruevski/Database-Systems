/*

За секој студент се чува изведен атрибут „num_projects“ кој го означува вкупниот број на проекти на студентот (бројот на записи за тој студент во релацијата Project).

Претпоставете дека атрибутот „num_projects“ веќе постои во релацијата Student и дека неговите тековни вредности се точни.

Да се напише/ат соодветниот/те тригер/и за одржување на конзистентноста на атрибутот „num_projects“ при додавање и бришење проекти.
*/
CREATE TRIGGER zgolemigo
AFTER INSERT ON Project
FOR EACH ROW
BEGIN
    UPDATE Student
    SET num_projects = num_projects + 1
    WHERE student_id = NEW.student_id;
END;

CREATE TRIGGER namaligo
AFTER DELETE ON Project
FOR EACH ROW
BEGIN
    UPDATE Student
    SET num_projects = num_projects -1 
    WHERE student_id = OLD.student_id;
END;