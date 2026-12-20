-- ============================================================
-- Nümunə məlumatlar - data.sql
-- Əvvəl schema.sql işlədilməlidir.
-- ============================================================
USE course_registration;

-- Fakültələr (4)
INSERT INTO departments (dept_id, dept_name, building) VALUES
(1, 'Kompüter elmləri', 'A korpusu'),
(2, 'Riyaziyyat',       'C korpusu'),
(3, 'İqtisadiyyat',     'B korpusu'),
(4, 'Fizika',           'D korpusu');

-- Müəllimlər (7)
INSERT INTO instructors (instructor_id, full_name, dept_id) VALUES
(1, 'R. Həsənov',  1),
(2, 'N. İsmayılov', 1),
(3, 'L. Əliyeva',  2),
(4, 'K. Babayev',  2),
(5, 'F. Quliyev',  3),
(6, 'S. Rəhimova', 3),
(7, 'E. Nağıyev',  4);

-- Kurslar (10) - PHYS210 kursunun heç bir tələbəsi yoxdur
INSERT INTO courses (course_code, title, credits, dept_id, instructor_id) VALUES
('CS101',   'Proqramlaşdırmaya giriş', 4, 1, 1),
('CS205',   'Verilənlər bazası',       3, 1, 2),
('CS310',   'Alqoritmlər',             4, 1, 2),
('MATH101', 'Riyazi analiz',           4, 2, 4),
('MATH201', 'Xətti cəbr',              3, 2, 3),
('STAT150', 'Statistika',              3, 2, 4),
('ECON110', 'Mikroiqtisadiyyat',       3, 3, 5),
('ECON220', 'Makroiqtisadiyyat',       3, 3, 6),
('PHYS101', 'Fizika I',                4, 4, 7),
('PHYS210', 'Optika',                  3, 4, 7);

-- Tələbələr (16) - S116 heç bir kursa yazılmayıb
INSERT INTO students (student_id, full_name, email) VALUES
('S101', 'Aysel Məmmədova',  'aysel@uni.edu'),
('S102', 'Tural Kərimov',    'tural@uni.edu'),
('S103', 'Leyla Hüseynova',  'leyla@uni.edu'),
('S104', 'Elvin Əliyev',     'elvin@uni.edu'),
('S105', 'Nigar Qasımova',   'nigar@uni.edu'),
('S106', 'Rəşad Süleymanov', 'resad@uni.edu'),
('S107', 'Günel Abdullayeva','gunel@uni.edu'),
('S108', 'Orxan Bayramov',   'orxan@uni.edu'),
('S109', 'Səbinə Nəsirova',  'sebine@uni.edu'),
('S110', 'Kamran Cəfərov',   'kamran@uni.edu'),
('S111', 'Aynur Rüstəmova',  'aynur@uni.edu'),
('S112', 'Vüsal Hacıyev',    'vusal@uni.edu'),
('S113', 'Nərmin Əhmədova',  'nermin@uni.edu'),
('S114', 'Emil Zeynalov',    'emil@uni.edu'),
('S115', 'Xəyalə İbrahimova','xeyale@uni.edu'),
('S116', 'Murad Sadıqov',    'murad@uni.edu');

-- Telefonlar (bir tələbənin bir neçə nömrəsi ola bilər)
INSERT INTO student_phones (student_id, phone) VALUES
('S101', '050-111-2233'), ('S101', '055-444-5566'),
('S102', '070-222-3344'),
('S103', '051-333-4455'), ('S103', '077-666-7788'),
('S104', '050-123-4567'),
('S105', '055-234-5678'), ('S105', '070-345-6789'),
('S106', '051-456-7890'),
('S107', '077-567-8901'),
('S108', '050-678-9012'),
('S109', '055-789-0123'), ('S109', '051-890-1234'),
('S110', '070-901-2345'),
('S111', '077-012-3456'),
('S112', '050-321-6547'),
('S113', '055-654-9873'),
('S114', '051-987-6543'),
('S115', '070-147-2583'),
('S116', '077-258-3691');

-- Semestrlər
INSERT INTO semesters (semester_id, name) VALUES
(1, 'Yaz 2026'),
(2, 'Payız 2026');

-- Qeydiyyatlar: Yaz 2026 (8 sətir)
INSERT INTO enrollments (student_id, course_code, semester_id, grade) VALUES
('S103', 'ECON110', 1, 82),
('S101', 'MATH101', 1, 87),
('S104', 'STAT150', 1, 79),
('S106', 'ECON110', 1, 64),
('S109', 'ECON110', 1, 90),
('S111', 'PHYS101', 1, 85),
('S108', 'STAT150', 1, 71),
('S107', 'CS101',   1, 42);   -- S107 bu kursu Yaz 2026-da kəsilib, Payızda təkrar götürür

-- Qeydiyyatlar: Payız 2026 (43 sətir)
INSERT INTO enrollments (student_id, course_code, semester_id, grade) VALUES
-- S101 (4 kurs)
('S101', 'CS101',   2, 91),
('S101', 'MATH201', 2, 78),
('S101', 'CS205',   2, 85),
('S101', 'STAT150', 2, 72),
-- S102 (4 kurs)
('S102', 'CS101',   2, 65),
('S102', 'CS205',   2, 88),
('S102', 'CS310',   2, 70),
('S102', 'MATH101', 2, 60),
-- S103
('S103', 'MATH201', 2, 95),
('S103', 'STAT150', 2, 90),
('S103', 'ECON220', 2, 84),
-- S104
('S104', 'CS101',   2, 77),
('S104', 'MATH101', 2, 81),
('S104', 'PHYS101', 2, 69),
-- S105 (5 kurs)
('S105', 'CS205',   2, 92),
('S105', 'CS310',   2, 89),
('S105', 'MATH201', 2, 74),
('S105', 'STAT150', 2, 80),
('S105', 'PHYS101', 2, 86),
-- S106
('S106', 'ECON110', 2, 70),
('S106', 'ECON220', 2, 75),
('S106', 'STAT150', 2, 68),
-- S107 (CS101-i təkrar götürür)
('S107', 'CS101',   2, 58),
('S107', 'MATH101', 2, 66),
-- S108
('S108', 'PHYS101', 2, 90),
('S108', 'MATH101', 2, 85),
('S108', 'CS101',   2, 79),
-- S109 (4 kurs)
('S109', 'ECON110', 2, 88),
('S109', 'ECON220', 2, 92),
('S109', 'STAT150', 2, 77),
('S109', 'MATH201', 2, 81),
-- S110
('S110', 'CS310',   2, 73),
('S110', 'CS205',   2, 67),
-- S111
('S111', 'MATH101', 2, 94),
('S111', 'MATH201', 2, 89),
('S111', 'PHYS101', 2, 91),
-- S112
('S112', 'CS101',   2, 83),
-- S113
('S113', 'ECON110', 2, 61),
('S113', 'STAT150', 2, 59),
-- S114
('S114', 'CS205',   2, 76),
('S114', 'CS101',   2, 84),
('S114', 'ECON110', 2, 72),
-- S115
('S115', 'PHYS101', 2, 55);
