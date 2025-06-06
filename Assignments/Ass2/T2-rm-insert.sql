/*****PLEASE ENTER YOUR DETAILS BELOW*****/
--T2-rm-insert.sql

--Student ID: 33520089
--Student Name: Aw Shen Yang

/* Comments for your marker:




*/
SET ECHO ON;
SPOOL assignment2_task2_output.txt;

-- Task 2 Load the COMPETITOR, ENTRY and TEAM tables with your own
-- test data following the data requirements expressed in the brief

-- =======================================
-- COMPETITOR
-- =======================================
-- 15 competitors total
-- At least 5 Monash student/staff      (Monash student/staff = 'Y' (Yes))

-- At least 5 non-Monash student/staff  (non-Monash student/staff = 'N' (No))

-- Monash
INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES (1, 'Alice', 'Smith', 'F', TO_DATE('1999-06-12','YYYY-MM-DD'), 'alice.smith@mail.com', 'Y', '0411111111'); -- Monash
INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES (2, 'Bob', 'Brown', 'M', TO_DATE('1998-03-09','YYYY-MM-DD'), 'bob.brown@mail.com', 'Y', '0411111112'); -- Monash
INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES (3, 'Charlie', 'Davis', 'U', TO_DATE('2000-12-21','YYYY-MM-DD'), 'charlie.davis@mail.com', 'Y', '0411111113'); -- Monash
INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES (4, 'Diana', 'Evans', 'F', TO_DATE('1997-10-30','YYYY-MM-DD'), 'diana.evans@mail.com', 'Y', '0411111114'); -- Monash
INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES (5, 'Ethan', 'Foster', 'M', TO_DATE('1996-05-17','YYYY-MM-DD'), 'ethan.foster@mail.com', 'Y', '0411111115'); -- Monash

-- Non-Monash
INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES (6, 'Fay', 'Green', 'F', TO_DATE('1995-07-15','YYYY-MM-DD'), 'fay.green@mail.com', 'N', '0411111116'); -- Non-Monash
INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES (7, 'George', 'Hall', 'M', TO_DATE('1990-02-20','YYYY-MM-DD'), 'george.hall@mail.com', 'N', '0411111117'); -- Non-Monash
INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES (8, 'Hannah', 'Ivory', 'F', TO_DATE('1992-11-10','YYYY-MM-DD'), 'hannah.ivory@mail.com', 'N', '0411111118'); -- Non-Monash
INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES (9, 'Ian', 'Jones', 'M', TO_DATE('1994-04-04','YYYY-MM-DD'), 'ian.jones@mail.com', 'N', '0411111119'); -- Non-Monash
INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES (10, 'Jenny', 'King', 'F', TO_DATE('1988-01-26','YYYY-MM-DD'), 'jenny.king@mail.com', 'N', '0411111120'); -- Non-Monash

-- Extra competitors to make 15
INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES (11, 'Kyle', 'Lewis', 'M', TO_DATE('1993-06-06','YYYY-MM-DD'), 'kyle.lewis@mail.com', 'Y', '0411111121');
INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES (12, 'Laura', 'Martin', 'F', TO_DATE('2001-12-25','YYYY-MM-DD'), 'laura.martin@mail.com', 'N', '0411111122');
INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES (13, 'Matt', 'Nelson', 'M', TO_DATE('1999-09-09','YYYY-MM-DD'), 'matt.nelson@mail.com', 'Y', '0411111123');
INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES (14, 'Nina', 'Owens', 'F', TO_DATE('1990-05-05','YYYY-MM-DD'), 'nina.owens@mail.com', 'N', '0411111124');
INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES (15, 'Oscar', 'Perez', 'M', TO_DATE('2002-08-08','YYYY-MM-DD'), 'oscar.perez@mail.com', 'Y', '0411111125');

-- =======================================
-- ENTRY
-- =======================================


-- =======================================
-- TEAM
-- =======================================
-- 5 teams total
-- 2 teams with more than 2 members
-- 1 reused name across carnivals

-- Team with >2 members
INSERT INTO team (team_id, team_name, carn_date, event_id, entry_no) VALUES (3, 'ILOVEFIT2094', TO_DATE('2024-03-10','YYYY-MM-DD'), 102, 3);
INSERT INTO team (team_id, team_name, carn_date, event_id, entry_no) VALUES (4, 'ILOVEFIT2094', TO_DATE('2024-03-10','YYYY-MM-DD'), 102, 4);
INSERT INTO team (team_id, team_name, carn_date, event_id, entry_no) VALUES (5, 'ILOVEFIT2094', TO_DATE('2024-03-10','YYYY-MM-DD'), 102, 5);

-- Coyotes used in two different carnivals
INSERT INTO team (team_id, team_name, carn_date, event_id, entry_no) VALUES (1, 'Coyotes', TO_DATE('2024-03-10','YYYY-MM-DD'), 101, 1);
INSERT INTO team (team_id, team_name, carn_date, event_id, entry_no) VALUES (2, 'Coyotes', TO_DATE('2024-06-20','YYYY-MM-DD'), 201, 2);

-- Additional valid team
INSERT INTO team (team_id, team_name, carn_date, event_id, entry_no) VALUES (6, 'Database', TO_DATE('2024-06-20','YYYY-MM-DD'), 202, 6);



COMMIT;

SPOOL OFF;
SET ECHO OFF;