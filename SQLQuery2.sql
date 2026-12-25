USE master;
GO
DROP DATABASE IF EXISTS CodeAssess7DB;
GO
CREATE DATABASE CodeAssess7DB;
GO
USE CodeAssess7DB;
GO
DROP TABLE IF EXISTS dbo.students;
CREATE TABLE dbo.students (
    student_id    INT          NOT NULL,
    student_name  VARCHAR(20)  NOT NULL,
    city          VARCHAR(20)  NOT NULL,
    mentor_id     INT          NULL
);
INSERT INTO dbo.students (student_id, student_name, city, mentor_id)
VALUES (1, 'Aman',    'Pune',   NULL),
       (2, 'Bhumi',   'Mumbai', 1),
       (3, 'Chetan',  'Pune',   1),
       (4, 'Diya',    'Nagpur', 2),
       (5, 'Eklavya', 'Mumbai', 2),
       (6, 'Fatima',  'Pune',   3),
       (7, 'Gaurav',  'Nagpur', NULL),
       (8, 'Hina',    'Mumbai', 3);

DROP TABLE IF EXISTS dbo.courses;
CREATE TABLE dbo.courses (
    course_id     INT          NOT NULL,
    course_title  VARCHAR(20)  NOT NULL,
    credits       INT          NOT NULL
);
INSERT INTO dbo.courses (course_id, course_title, credits)
VALUES (101, 'Databases',    4),
       (102, 'Python',       4),
       (103, 'Statistics',   3),
       (104, 'Cloud Basics', 2),
       (105, 'Data Viz',     3);

DROP TABLE IF EXISTS dbo.enrollments;
CREATE TABLE dbo.enrollments (
    student_id  INT  NOT NULL,
    course_id   INT  NOT NULL,
    marks       INT  NOT NULL
);
INSERT INTO dbo.enrollments (student_id, course_id, marks)
VALUES (1, 101, 88),
       (1, 102, 92),
       (2, 101, 75),
       (3, 102, 64),
       (3, 103, 81),
       (4, 101, 45),
       (5, 104, 70),
       (6, 102, 58),
       (6, 103, 90),
       (8, 104, 83),
       (2, 103, 67);

DROP TABLE IF EXISTS dbo.grade_bands;
CREATE TABLE dbo.grade_bands (
    grade      CHAR(1)  NOT NULL,
    min_marks  INT      NOT NULL,
    max_marks  INT      NOT NULL
);
INSERT INTO dbo.grade_bands (grade, min_marks, max_marks)
VALUES ('A', 85, 100),
       ('B', 70, 84),
       ('C', 50, 69),
       ('D', 0,  49);

DROP TABLE IF EXISTS dbo.coding_club;
CREATE TABLE dbo.coding_club (
    student_name  VARCHAR(20)  NOT NULL
);
INSERT INTO dbo.coding_club (student_name)
VALUES ('Aman'),
       ('Chetan'),
       ('Fatima'),
       ('Hina'),
       ('Diya');

DROP TABLE IF EXISTS dbo.music_club;
CREATE TABLE dbo.music_club (
    student_name  VARCHAR(20)  NOT NULL
);
INSERT INTO dbo.music_club (student_name)
VALUES ('Bhumi'),
       ('Chetan'),
       ('Hina'),
       ('Eklavya');

SELECT name AS table_name FROM sys.tables ORDER BY name;