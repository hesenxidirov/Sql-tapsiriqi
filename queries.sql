-- ============================================================
-- Sorğular - queries.sql
-- Əvvəl schema.sql, sonra data.sql işlədilməlidir.
-- ============================================================
USE course_registration;

-- Q1: Bütün tələbələri ada görə sıralayın (A -> Z).
SELECT student_id, full_name, email
FROM students
ORDER BY full_name ASC;

-- Q2: Krediti 4 və daha çox olan bütün kursları göstərin.
SELECT course_code, title, credits
FROM courses
WHERE credits >= 4
ORDER BY credits DESC, course_code;

-- Q3: Adı verilmiş hərflə (məsələn, 'A') başlayan tələbələri tapın.
SELECT student_id, full_name
FROM students
WHERE full_name LIKE 'A%';

-- Q4: Hər qeydiyyatı tələbənin adı, kursun adı, semestr və qiymətlə birlikdə göstərin.
SELECT s.full_name AS student_name,
       c.title     AS course_title,
       sem.name    AS semester,
       e.grade
FROM enrollments e
JOIN students  s   ON s.student_id  = e.student_id
JOIN courses   c   ON c.course_code = e.course_code
JOIN semesters sem ON sem.semester_id = e.semester_id
ORDER BY sem.semester_id, s.full_name, c.title;

-- Q5: Hər kursu müəllimin adı və fakültənin adı ilə birlikdə göstərin.
SELECT c.course_code,
       c.title,
       i.full_name AS instructor,
       d.dept_name AS department
FROM courses c
JOIN instructors i ON i.instructor_id = c.instructor_id
JOIN departments d ON d.dept_id       = c.dept_id
ORDER BY d.dept_name, c.course_code;

-- Q6: Hər kursdakı tələbələrin sayını göstərin (0 tələbəsi olan kurslar daxil).
SELECT c.course_code,
       c.title,
       COUNT(e.student_id) AS student_count
FROM courses c
LEFT JOIN enrollments e ON e.course_code = c.course_code
GROUP BY c.course_code, c.title
ORDER BY student_count DESC, c.course_code;

-- Q7: Hər kursun orta qiymətini göstərin (yalnız ən azı 3 qeydiyyatı olan kurslar).
SELECT c.course_code,
       c.title,
       COUNT(e.student_id)    AS student_count,
       ROUND(AVG(e.grade), 2) AS avg_grade
FROM courses c
JOIN enrollments e ON e.course_code = c.course_code
GROUP BY c.course_code, c.title
HAVING COUNT(e.student_id) >= 3
ORDER BY avg_grade DESC;

-- Q8: Payız 2026 semestrində 3-dən çox kurs götürən tələbələri tapın.
SELECT s.student_id,
       s.full_name,
       COUNT(*) AS course_count
FROM enrollments e
JOIN students  s   ON s.student_id    = e.student_id
JOIN semesters sem ON sem.semester_id = e.semester_id
WHERE sem.name = 'Payız 2026'
GROUP BY s.student_id, s.full_name
HAVING COUNT(*) > 3
ORDER BY course_count DESC, s.full_name;

-- Q9: Orta qiyməti bütün tələbələrin (bütün qeydiyyatların) orta qiymətindən yüksək olan tələbələri tapın.
SELECT s.student_id,
       s.full_name,
       ROUND(AVG(e.grade), 2) AS avg_grade
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
GROUP BY s.student_id, s.full_name
HAVING AVG(e.grade) > (SELECT AVG(grade) FROM enrollments)
ORDER BY avg_grade DESC;

-- Q10: Hər tələbənin Payız 2026 semestrində götürdüyü ümumi krediti çoxdan aza doğru göstərin.
SELECT s.student_id,
       s.full_name,
       SUM(c.credits) AS total_credits
FROM enrollments e
JOIN students  s   ON s.student_id    = e.student_id
JOIN courses   c   ON c.course_code   = e.course_code
JOIN semesters sem ON sem.semester_id = e.semester_id
WHERE sem.name = 'Payız 2026'
GROUP BY s.student_id, s.full_name
ORDER BY total_credits DESC, s.full_name;

-- Q11: UPDATE - qiymət səhv daxil edilib: S107 tələbəsinin Payız 2026-da CS101 kursundakı qiymətini 58-dən 68-ə dəyişin.
UPDATE enrollments
SET grade = 68
WHERE student_id  = 'S107'
  AND course_code = 'CS101'
  AND semester_id = (SELECT semester_id FROM semesters WHERE name = 'Payız 2026');

-- Yoxlama:
SELECT student_id, course_code, semester_id, grade
FROM enrollments
WHERE student_id = 'S107' AND course_code = 'CS101';

-- Q12: DELETE - tələbə kursdan çıxır: S115 tələbəsinin Payız 2026-da PHYS101 kursundakı qeydiyyatını silin.
DELETE FROM enrollments
WHERE student_id  = 'S115'
  AND course_code = 'PHYS101'
  AND semester_id = (SELECT semester_id FROM semesters WHERE name = 'Payız 2026');

-- Yoxlama (nəticə boş olmalıdır, yəni qeydiyyat silinib):
SELECT * FROM enrollments WHERE student_id = 'S115';
