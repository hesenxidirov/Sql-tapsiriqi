-- ============================================================
-- Tələbələrin kurslara qeydiyyatı - schema.sql
-- DBMS: MySQL 8.0.16+
-- İşlətmə ardıcıllığı: schema.sql -> data.sql -> queries.sql
-- ============================================================

CREATE DATABASE IF NOT EXISTS course_registration
    CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE course_registration;

-- Faylı bir neçə dəfə işlətmək üçün cədvəllər xarici açarların tərsinə ardıcıllığı ilə silinir
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS student_phones;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS instructors;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS semesters;
DROP TABLE IF EXISTS departments;

-- 1. Fakültələr (bina məlumatı yalnız burada saxlanılır - 3NF)
CREATE TABLE departments (
    dept_id    INT AUTO_INCREMENT PRIMARY KEY,
    dept_name  VARCHAR(100) NOT NULL UNIQUE,
    building   VARCHAR(50)  NOT NULL
);

-- 2. Müəllimlər (hər müəllim bir fakültəyə aiddir)
CREATE TABLE instructors (
    instructor_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name     VARCHAR(100) NOT NULL,
    dept_id       INT NOT NULL,
    CONSTRAINT fk_instructors_dept
        FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

-- 3. Kurslar (hər kurs bir fakültəyə aiddir və bir müəllim tərəfindən tədris olunur)
CREATE TABLE courses (
    course_code   VARCHAR(10)  PRIMARY KEY,
    title         VARCHAR(150) NOT NULL,
    credits       INT          NOT NULL,
    dept_id       INT          NOT NULL,
    instructor_id INT          NOT NULL,
    CONSTRAINT chk_courses_credits CHECK (credits BETWEEN 1 AND 6),
    CONSTRAINT fk_courses_dept
        FOREIGN KEY (dept_id) REFERENCES departments(dept_id),
    CONSTRAINT fk_courses_instructor
        FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id)
);

-- 4. Tələbələr (e-poçt yalnız bir dəfə saxlanılır)
CREATE TABLE students (
    student_id VARCHAR(10)  PRIMARY KEY,
    full_name  VARCHAR(100) NOT NULL,
    email      VARCHAR(100) NOT NULL UNIQUE
);

-- 5. Tələbə telefonları (1NF: çoxqiymətli Phones sütunu ayrıca cədvələ çıxarıldı)
CREATE TABLE student_phones (
    student_id VARCHAR(10) NOT NULL,
    phone      VARCHAR(20) NOT NULL,
    PRIMARY KEY (student_id, phone),
    CONSTRAINT fk_phones_student
        FOREIGN KEY (student_id) REFERENCES students(student_id)
        ON DELETE CASCADE
);

-- 6. Semestrlər
CREATE TABLE semesters (
    semester_id INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(30) NOT NULL UNIQUE
);

-- 7. Qeydiyyatlar (tələbə-kurs-semestr; çox-çox əlaqəni həll edən birləşdirici cədvəl)
-- Mürəkkəb birincili açar eyni tələbənin eyni semestrdə eyni kursa iki dəfə yazılmasının qarşısını alır
CREATE TABLE enrollments (
    student_id  VARCHAR(10) NOT NULL,
    course_code VARCHAR(10) NOT NULL,
    semester_id INT         NOT NULL,
    grade       DECIMAL(5,2) NULL,
    PRIMARY KEY (student_id, course_code, semester_id),
    CONSTRAINT chk_enrollments_grade CHECK (grade BETWEEN 0 AND 100),
    CONSTRAINT fk_enr_student
        FOREIGN KEY (student_id)  REFERENCES students(student_id),
    CONSTRAINT fk_enr_course
        FOREIGN KEY (course_code) REFERENCES courses(course_code),
    CONSTRAINT fk_enr_semester
        FOREIGN KEY (semester_id) REFERENCES semesters(semester_id)
);
