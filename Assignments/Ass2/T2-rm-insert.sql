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
-- Requirement: At least 5 Monash students/staff (comp_unistatus = 'Y')
INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) 
VALUES (1, 'Alice', 'Smith', 'F', TO_DATE('1999-06-12','YYYY-MM-DD'), 'alice.smith@monash.edu', 'Y', '0411111111'); 

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) 
VALUES (2, 'Bob', 'Johnson', 'M', TO_DATE('1995-03-15','YYYY-MM-DD'), 'bob.johnson@monash.edu', 'Y', '0422222222');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) 
VALUES (3, 'Carol', 'Williams', 'F', TO_DATE('1988-11-25','YYYY-MM-DD'), 'carol.williams@monash.edu', 'Y', '0433333333');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) 
VALUES (4, 'David', 'Brown', 'M', TO_DATE('2000-01-30','YYYY-MM-DD'), 'david.brown@monash.edu', 'Y', '0444444444');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) 
VALUES (5, 'Eve', 'Davis', 'F', TO_DATE('1997-07-18','YYYY-MM-DD'), 'eve.davis@monash.edu', 'Y', '0455555555');

-- Requirement: At least 5 non-Monash competitors (comp_unistatus = 'N')
INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) 
VALUES (6, 'Frank', 'Miller', 'M', TO_DATE('1992-09-05','YYYY-MM-DD'), 'frank.miller@gmail.com', 'N', '0466666666');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) 
VALUES (7, 'Grace', 'Wilson', 'F', TO_DATE('1985-12-14','YYYY-MM-DD'), 'grace.wilson@outlook.com', 'N', '0477777777');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) 
VALUES (8, 'Henry', 'Moore', 'M', TO_DATE('1990-04-22','YYYY-MM-DD'), 'henry.moore@yahoo.com', 'N', '0488888888');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) 
VALUES (9, 'Ivy', 'Taylor', 'F', TO_DATE('1993-08-11','YYYY-MM-DD'), 'ivy.taylor@hotmail.com', 'N', '0499999999');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) 
VALUES (10, 'Jack', 'Anderson', 'M', TO_DATE('1987-02-28','YYYY-MM-DD'), 'jack.anderson@gmail.com', 'N', '0400000000');

-- Additional competitors to reach 15 total (5 more)
INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) 
VALUES (11, 'Karen', 'Thomas', 'F', TO_DATE('1994-05-17','YYYY-MM-DD'), 'karen.thomas@monash.edu', 'Y', '0412345678');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) 
VALUES (12, 'Leo', 'Jackson', 'M', TO_DATE('1996-10-09','YYYY-MM-DD'), 'leo.jackson@gmail.com', 'N', '0423456789');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) 
VALUES (13, 'Mia', 'White', 'F', TO_DATE('1991-07-23','YYYY-MM-DD'), 'mia.white@monash.edu', 'Y', '0434567890');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) 
VALUES (14, 'Noah', 'Harris', 'M', TO_DATE('1989-03-31','YYYY-MM-DD'), 'noah.harris@outlook.com', 'N', '0445678901');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) 
VALUES (15, 'Olivia', 'Martin', 'F', TO_DATE('1998-12-07','YYYY-MM-DD'), 'olivia.martin@monash.edu', 'Y', '0456789012');
-- =======================================
-- ENTRY
-- =======================================
-- Requirement: Include at least 6 events from 3 different carnivals
-- Requirement: Have at least 5 competitors who join more than 2 events
-- Requirement: Have at least 2 uncompleted entries (registration only)

-- Carnival 1 (22/SEP/2024) - Event 1 (5K) - 3 entries
INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, char_id)
VALUES (1, 1, 
        TO_DATE('22-SEP-2024 09:30:00', 'DD-MON-YYYY HH24:MI:SS'), 
        TO_DATE('22-SEP-2024 09:45:12', 'DD-MON-YYYY HH24:MI:SS'),
        TO_DATE('00:15:12', 'HH24:MI:SS'),
        1, 1); -- Alice Smith (competes in 3 events)

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, char_id)
VALUES (1, 2, 
        TO_DATE('22-SEP-2024 09:30:00', 'DD-MON-YYYY HH24:MI:SS'), 
        TO_DATE('22-SEP-2024 09:44:30', 'DD-MON-YYYY HH24:MI:SS'),
        TO_DATE('00:14:30', 'HH24:MI:SS'),
        2, 2); -- Bob Johnson

-- Carnival 1 - Event 2 (10K) - 2 entries
INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, char_id)
VALUES (1, 1, 
        TO_DATE('22-SEP-2024 08:30:00', 'DD-MON-YYYY HH24:MI:SS'), 
        TO_DATE('22-SEP-2024 08:55:25', 'DD-MON-YYYY HH24:MI:SS'),
        TO_DATE('00:25:25', 'HH24:MI:SS'),
        3, 3); -- Carol Williams (competes in 3 events)

-- Carnival 2 (05/OCT/2024) - Event 3 (5K) - 3 entries
INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, char_id)
VALUES (3, 1, 
        TO_DATE('05-OCT-2024 09:00:00', 'DD-MON-YYYY HH24:MI:SS'), 
        TO_DATE('05-OCT-2024 09:15:55', 'DD-MON-YYYY HH24:MI:SS'),
        TO_DATE('00:15:55', 'HH24:MI:SS'),
        5, 4); -- Eve Davis (competes in 3 events)

-- Carnival 2 - Event 4 (10K) - 2 entries
INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, char_id)
VALUES (4, 1, 
        TO_DATE('05-OCT-2024 08:30:00', 'DD-MON-YYYY HH24:MI:SS'), 
        TO_DATE('05-OCT-2024 08:55:15', 'DD-MON-YYYY HH24:MI:SS'),
        TO_DATE('00:25:15', 'HH24:MI:SS'),
        7, 1); -- Grace Wilson (competes in 3 events)

-- Carnival 2 - Event 5 (21K) - 3 entries (team Coyotes)
INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, char_id)
VALUES (5, 1, 
        TO_DATE('05-OCT-2024 08:00:00', 'DD-MON-YYYY HH24:MI:SS'), 
        TO_DATE('05-OCT-2024 09:05:30', 'DD-MON-YYYY HH24:MI:SS'),
        TO_DATE('01:05:30', 'HH24:MI:SS'),
        9, 2); -- Ivy Taylor (competes in 3 events)

-- Carnival 3 (02/FEB/2025) - Event 6 (3K) - 2 entries
INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, char_id)
VALUES (6, 1, 
        TO_DATE('02-FEB-2025 08:30:00', 'DD-MON-YYYY HH24:MI:SS'), 
        TO_DATE('02-FEB-2025 08:45:20', 'DD-MON-YYYY HH24:MI:SS'),
        TO_DATE('00:15:20', 'HH24:MI:SS'),
        1, 3); -- Alice Smith (2nd event)

-- Carnival 3 - Event 7 (5K) - 3 entries
INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, char_id)
VALUES (7, 1, 
        TO_DATE('02-FEB-2025 08:30:00', 'DD-MON-YYYY HH24:MI:SS'), 
        TO_DATE('02-FEB-2025 08:45:30', 'DD-MON-YYYY HH24:MI:SS'),
        TO_DATE('00:15:30', 'HH24:MI:SS'),
        3, 4); -- Carol Williams (2nd event)

-- Carnival 3 - Event 8 (10K) - 1 entry (team Coyotes)
INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, char_id)
VALUES (8, 1, 
        TO_DATE('02-FEB-2025 08:00:00', 'DD-MON-YYYY HH24:MI:SS'), 
        TO_DATE('02-FEB-2025 08:25:10', 'DD-MON-YYYY HH24:MI:SS'),
        TO_DATE('00:25:10', 'HH24:MI:SS'),
        5, 1); -- Eve Davis (2nd event)

-- Carnival 3 - Event 9 (21K) - 1 entry
INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, char_id)
VALUES (9, 1, 
        TO_DATE('02-FEB-2025 08:00:00', 'DD-MON-YYYY HH24:MI:SS'), 
        TO_DATE('02-FEB-2025 09:05:45', 'DD-MON-YYYY HH24:MI:SS'),
        TO_DATE('01:05:45', 'HH24:MI:SS'),
        7, 2); -- Grace Wilson (2nd event)

-- Carnival 4 (15/MAR/2025) - Event 10 (3K) - 3 entries
INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, char_id)
VALUES (10, 1, 
        TO_DATE('15-MAR-2025 08:00:00', 'DD-MON-YYYY HH24:MI:SS'), 
        TO_DATE('15-MAR-2025 08:15:20', 'DD-MON-YYYY HH24:MI:SS'),
        TO_DATE('00:15:20', 'HH24:MI:SS'),
        9, 3); -- Ivy Taylor (2nd event)

-- Carnival 4 - Event 11 (42K) - 2 entries
INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, char_id)
VALUES (11, 1, 
        TO_DATE('15-MAR-2025 07:45:00', 'DD-MON-YYYY HH24:MI:SS'), 
        TO_DATE('15-MAR-2025 10:50:15', 'DD-MON-YYYY HH24:MI:SS'),
        TO_DATE('03:05:15', 'HH24:MI:SS'),
        1, 4); -- Alice Smith (3rd event)

-- Carnival 5 (29/JUN/2025) - Event 12 (5K) - 3 entries
INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, char_id)
VALUES (12, 1, 
        TO_DATE('29-JUN-2025 08:45:00', 'DD-MON-YYYY HH24:MI:SS'), 
        TO_DATE('29-JUN-2025 09:00:45', 'DD-MON-YYYY HH24:MI:SS'),
        TO_DATE('00:15:45', 'HH24:MI:SS'),
        3, 1); -- Carol Williams (3rd event)

-- Carnival 5 - Event 13 (10K) - 2 entries
INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, char_id)
VALUES (13, 1, 
        TO_DATE('29-JUN-2025 08:30:00', 'DD-MON-YYYY HH24:MI:SS'), 
        TO_DATE('29-JUN-2025 08:55:20', 'DD-MON-YYYY HH24:MI:SS'),
        TO_DATE('00:25:20', 'HH24:MI:SS'),
        5, 2); -- Eve Davis (3rd event)

-- Carnival 5 - Event 14 (21K) - 2 entries
INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, char_id)
VALUES (14, 1, 
        TO_DATE('29-JUN-2025 08:00:00', 'DD-MON-YYYY HH24:MI:SS'), 
        TO_DATE('29-JUN-2025 09:05:15', 'DD-MON-YYYY HH24:MI:SS'),
        TO_DATE('01:05:15', 'HH24:MI:SS'),
        7, 3); -- Grace Wilson (3rd event)

-- Additional entries to show competitors in multiple events
INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, char_id)
VALUES (1, 3, 
        TO_DATE('22-SEP-2024 09:30:00', 'DD-MON-YYYY HH24:MI:SS'), 
        TO_DATE('22-SEP-2024 09:46:30', 'DD-MON-YYYY HH24:MI:SS'),
        TO_DATE('00:16:30', 'HH24:MI:SS'),
        9, 4); -- Ivy Taylor (2nd event)

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, char_id)
VALUES (3, 2, 
        TO_DATE('05-OCT-2024 09:00:00', 'DD-MON-YYYY HH24:MI:SS'), 
        TO_DATE('05-OCT-2024 09:16:30', 'DD-MON-YYYY HH24:MI:SS'),
        TO_DATE('00:16:30', 'HH24:MI:SS'),
        10, 1); -- Jack Anderson

-- Requirement: 2 uncompleted entries (registration only)
INSERT INTO entry (event_id, entry_no, comp_no)
VALUES (10, 2, 11); -- Karen Thomas (registered but didn't run)

INSERT INTO entry (event_id, entry_no, comp_no)
VALUES (12, 2, 12); -- Leo Jackson (registered but didn't run)

-- Add additional entries for Coyotes team in event 5 (21K)
INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no)
VALUES (5, 2, 
        TO_DATE('05-OCT-2024 08:00:00', 'DD-MON-YYYY HH24:MI:SS'), 
        TO_DATE('05-OCT-2024 09:07:15', 'DD-MON-YYYY HH24:MI:SS'),
        TO_DATE('01:07:15', 'HH24:MI:SS'),
        11); -- Karen Thomas (team Coyotes)

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, char_id)
VALUES (5, 3, 
        TO_DATE('05-OCT-2024 08:00:00', 'DD-MON-YYYY HH24:MI:SS'), 
        TO_DATE('05-OCT-2024 09:08:30', 'DD-MON-YYYY HH24:MI:SS'),
        TO_DATE('01:08:30', 'HH24:MI:SS'),
        12, 1); -- Leo Jackson (team Coyotes)

-- Additional entries
INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, char_id)
VALUES (1, 4, 
        TO_DATE('22-SEP-2024 09:30:00', 'DD-MON-YYYY HH24:MI:SS'), 
        TO_DATE('22-SEP-2024 09:48:15', 'DD-MON-YYYY HH24:MI:SS'),
        TO_DATE('00:18:15', 'HH24:MI:SS'),
        13, 2); -- Mia White 

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, char_id)
VALUES (1, 5, 
        TO_DATE('22-SEP-2024 09:30:00', 'DD-MON-YYYY HH24:MI:SS'), 
        TO_DATE('22-SEP-2024 09:42:50', 'DD-MON-YYYY HH24:MI:SS'),
        TO_DATE('00:12:50', 'HH24:MI:SS'),
        14, 3); -- Noah Harris

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, char_id)
VALUES (1, 2, 
        TO_DATE('22-SEP-2024 08:30:00', 'DD-MON-YYYY HH24:MI:SS'), 
        TO_DATE('22-SEP-2024 08:58:10', 'DD-MON-YYYY HH24:MI:SS'),
        TO_DATE('00:28:10', 'HH24:MI:SS'),
        15, 3); -- Olivia Martin

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, char_id)
VALUES (3, 3, 
        TO_DATE('05-OCT-2024 09:00:00', 'DD-MON-YYYY HH24:MI:SS'), 
        TO_DATE('05-OCT-2024 09:18:20', 'DD-MON-YYYY HH24:MI:SS'),
        TO_DATE('00:18:20', 'HH24:MI:SS'),
        2, 4); -- Bob Johnson

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, char_id)
VALUES (4, 2, 
        TO_DATE('05-OCT-2024 08:30:00', 'DD-MON-YYYY HH24:MI:SS'), 
        TO_DATE('05-OCT-2024 08:57:45', 'DD-MON-YYYY HH24:MI:SS'),
        TO_DATE('00:27:45', 'HH24:MI:SS'),
        4, 4); -- David Brown 

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, char_id)
VALUES (6, 2, 
        TO_DATE('02-FEB-2025 08:30:00', 'DD-MON-YYYY HH24:MI:SS'), 
        TO_DATE('02-FEB-2025 08:43:10', 'DD-MON-YYYY HH24:MI:SS'),
        TO_DATE('00:13:10', 'HH24:MI:SS'),
        6, 1); -- Frank Miller

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, char_id)
VALUES (7, 2, 
        TO_DATE('02-FEB-2025 08:30:00', 'DD-MON-YYYY HH24:MI:SS'), 
        TO_DATE('02-FEB-2025 08:47:25', 'DD-MON-YYYY HH24:MI:SS'),
        TO_DATE('00:17:25', 'HH24:MI:SS'),
        8, 2); -- Henry Moore

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, char_id)
VALUES (10, 3, 
        TO_DATE('15-MAR-2025 08:00:00', 'DD-MON-YYYY HH24:MI:SS'), 
        TO_DATE('15-MAR-2025 08:14:30', 'DD-MON-YYYY HH24:MI:SS'),
        TO_DATE('00:14:30', 'HH24:MI:SS'),
        10, 3); -- Jack Anderson

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, char_id)
VALUES (11, 2, 
        TO_DATE('15-MAR-2025 07:45:00', 'DD-MON-YYYY HH24:MI:SS'), 
        TO_DATE('15-MAR-2025 10:55:30', 'DD-MON-YYYY HH24:MI:SS'),
        TO_DATE('03:10:30', 'HH24:MI:SS'),
        3, 4); -- Carol Williams (3rd event)

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, char_id)
VALUES (12, 3, 
        TO_DATE('29-JUN-2025 08:45:00', 'DD-MON-YYYY HH24:MI:SS'), 
        TO_DATE('29-JUN-2025 09:02:15', 'DD-MON-YYYY HH24:MI:SS'),
        TO_DATE('00:17:15', 'HH24:MI:SS'),
        6, 1); -- Frank Miller

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, char_id)
VALUES (13, 2, 
        TO_DATE('29-JUN-2025 08:30:00', 'DD-MON-YYYY HH24:MI:SS'), 
        TO_DATE('29-JUN-2025 08:57:40', 'DD-MON-YYYY HH24:MI:SS'),
        TO_DATE('00:27:40', 'HH24:MI:SS'),
        8, 2); -- Henry Moore

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, char_id)
VALUES (14, 2, 
        TO_DATE('29-JUN-2025 08:00:00', 'DD-MON-YYYY HH24:MI:SS'), 
        TO_DATE('29-JUN-2025 09:08:20', 'DD-MON-YYYY HH24:MI:SS'),
        TO_DATE('01:08:20', 'HH24:MI:SS'),
        10, 1); -- Jack Anderson 

-- Requirement: 3rd uncompleted entry (registration only)
INSERT INTO entry (event_id, entry_no, comp_no)
VALUES (7, 3, 15); -- Olivia Martin (registered but didn't run)


-- =======================================
-- TEAM
-- =======================================
-- Requirement: 2 teams with more than 2 members
-- Requirement: At least one team name used in two different carnivals

-- Team 1: Thunderbolts (3 members) - Carnival 1, Event 1 (5K)
INSERT INTO team (team_id, team_name, carn_date, event_id, entry_no)
VALUES (1, 'Thunderbolts', TO_DATE('22/SEP/2024','DD/MON/YYYY'), 1, 1);

-- Team 2: Coyotes (3 members) - Carnival 2, Event 5 (21K)
INSERT INTO team (team_id, team_name, carn_date, event_id, entry_no)
VALUES (2, 'Coyotes', TO_DATE('05/OCT/2024','DD/MON/YYYY'), 5, 1);

-- Team 3: Coyotes (different carnival) - Carnival 3, Event 8 (10K)
INSERT INTO team (team_id, team_name, carn_date, event_id, entry_no)
VALUES (3, 'Coyotes', TO_DATE('02/FEB/2025','DD/MON/YYYY'), 8, 1);

-- Team 4: Lone Wolves - Carnival 4, Event 10 (3K)
INSERT INTO team (team_id, team_name, carn_date, event_id, entry_no)
VALUES (4, 'Lone Wolves', TO_DATE('15/MAR/2025','DD/MON/YYYY'), 10, 1);

-- Team 5: Solo Flyers - Carnival 5, Event 13 (10K)
INSERT INTO team (team_id, team_name, carn_date, event_id, entry_no)
VALUES (5, 'Solo Flyers', TO_DATE('29/JUN/2025','DD/MON/YYYY'), 13, 1);

-- Assign team members
-- Thunderbolts (3 members) - satisfies "teams with more than 2 members"
UPDATE entry SET team_id = 1 WHERE event_id = 1 AND entry_no IN (1, 2, 3);

-- Coyotes (3 members) - satisfies "teams with more than 2 members"
UPDATE entry SET team_id = 2 WHERE event_id = 5 AND entry_no IN (1, 2, 3);

-- Other teams (single members)
UPDATE entry SET team_id = 3 WHERE event_id = 8 AND entry_no = 1;
UPDATE entry SET team_id = 4 WHERE event_id = 10 AND entry_no = 1;
UPDATE entry SET team_id = 5 WHERE event_id = 13 AND entry_no = 1;

COMMIT;

SPOOL OFF;
SET ECHO OFF;