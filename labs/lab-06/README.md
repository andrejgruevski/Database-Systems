Релационата база е дефинирана преку следните релации:

Company(company_id, name, city)
Internship(internship_id, title, company_id*, work_type, salary, duration)
Student(student_id, name, study_program, year)
Skill(skill_id, name)
Student_Skill(student_id*, skill_id*, level)
Internship_Skill(internship_id*, skill_id*)
Application(student_id*, internship_id*, apply_date, status)
Review(student_id*, internship_id*, rating)

work_type: REMOTE, ONSITE или HYBRID
status: ACCEPTED (примен), REJECTED (одбиен) или PENDING (на чекање)
level: ниво на вештината од 1 до 5
rating: оценка за праксата од 1 до 10
duration: траење во месеци
