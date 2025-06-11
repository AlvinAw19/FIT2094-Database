/*****PLEASE ENTER YOUR DETAILS BELOW*****/
--T2-rm-insert.sql

--Student ID: 33520089
--Student Name: Aw Shen Yang

/* Comments for your marker:

AI Declaration:
Name, Date of birth and email address are generated using ChatGPT. 
*/

-- Task 2 Load the COMPETITOR, ENTRY and TEAM tables with your own
-- test data following the data requirements expressed in the brief

-- =======================================
-- COMPETITOR
-- =======================================
INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 1,
           'Alice',
           'Smith',
           'F',
           TO_DATE('1999-06-12','YYYY-MM-DD'),
           'alice.smith@monash.edu',
           'Y',
           '0411111111' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 2,
           'Bob',
           'Johnson',
           'M',
           TO_DATE('1995-03-15','YYYY-MM-DD'),
           'bob.johnson@monash.edu',
           'Y',
           '0422222222' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 3,
           'Carol',
           'Williams',
           'F',
           TO_DATE('1988-11-25','YYYY-MM-DD'),
           'carol.williams@monash.edu',
           'Y',
           '0433333333' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 4,
           'David',
           'Brown',
           'M',
           TO_DATE('2000-01-30','YYYY-MM-DD'),
           'david.brown@monash.edu',
           'Y',
           '0444444444' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 5,
           'Eve',
           'Davis',
           'F',
           TO_DATE('1997-07-18','YYYY-MM-DD'),
           'eve.davis@monash.edu',
           'Y',
           '0455555555' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 6,
           'Frank',
           'Miller',
           'M',
           TO_DATE('1992-09-05','YYYY-MM-DD'),
           'frank.miller@gmail.com',
           'N',
           '0466666666' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 7,
           'Grace',
           'Wilson',
           'F',
           TO_DATE('1985-12-14','YYYY-MM-DD'),
           'grace.wilson@outlook.com',
           'N',
           '0477777777' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 8,
           'Henry',
           'Moore',
           'M',
           TO_DATE('1990-04-22','YYYY-MM-DD'),
           'henry.moore@yahoo.com',
           'N',
           '0488888888' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 9,
           'Ivy',
           'Taylor',
           'F',
           TO_DATE('1993-08-11','YYYY-MM-DD'),
           'ivy.taylor@hotmail.com',
           'N',
           '0499999999' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 10,
           'Jack',
           'Anderson',
           'M',
           TO_DATE('1987-02-28','YYYY-MM-DD'),
           'jack.anderson@gmail.com',
           'N',
           '0400000000' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 11,
           'Karen',
           'Thomas',
           'F',
           TO_DATE('1994-05-17','YYYY-MM-DD'),
           'karen.thomas@monash.edu',
           'Y',
           '0412345678' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 12,
           'Leo',
           'Jackson',
           'M',
           TO_DATE('1996-10-09','YYYY-MM-DD'),
           'leo.jackson@gmail.com',
           'N',
           '0423456789' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 13,
           'Mia',
           'White',
           'F',
           TO_DATE('1991-07-23','YYYY-MM-DD'),
           'mia.white@monash.edu',
           'Y',
           '0434567890' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 14,
           'Noah',
           'Harris',
           'M',
           TO_DATE('1989-03-31','YYYY-MM-DD'),
           'noah.harris@outlook.com',
           'N',
           '0445678901' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 15,
           'Olivia',
           'Martin',
           'F',
           TO_DATE('1998-12-07','YYYY-MM-DD'),
           'olivia.martin@monash.edu',
           'Y',
           '0456789012' );

-- =======================================
-- ENTRY
-- =======================================
INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    char_id
) VALUES ( 1,
           1,
           TO_DATE('09:30:00','HH24:MI:SS'),
           TO_DATE('09:45:12','HH24:MI:SS'),
           TO_DATE('00:15:12','HH24:MI:SS'),
           1,
           1 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    char_id
) VALUES ( 1,
           2,
           TO_DATE('09:30:00','HH24:MI:SS'),
           TO_DATE('09:44:30','HH24:MI:SS'),
           TO_DATE('00:14:30','HH24:MI:SS'),
           2,
           2 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    char_id
) VALUES ( 1,
           6,
           TO_DATE('08:30:00','HH24:MI:SS'),
           TO_DATE('08:55:25','HH24:MI:SS'),
           TO_DATE('00:25:25','HH24:MI:SS'),
           3,
           3 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    char_id
) VALUES ( 3,
           1,
           TO_DATE('09:00:00','HH24:MI:SS'),
           TO_DATE('09:15:55','HH24:MI:SS'),
           TO_DATE('00:15:55','HH24:MI:SS'),
           5,
           4 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    char_id
) VALUES ( 4,
           1,
           TO_DATE('08:30:00','HH24:MI:SS'),
           TO_DATE('08:55:15','HH24:MI:SS'),
           TO_DATE('00:25:15','HH24:MI:SS'),
           7,
           1 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    char_id
) VALUES ( 5,
           1,
           TO_DATE('08:00:00','HH24:MI:SS'),
           TO_DATE('09:05:30','HH24:MI:SS'),
           TO_DATE('01:05:30','HH24:MI:SS'),
           9,
           2 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    char_id
) VALUES ( 6,
           1,
           TO_DATE('08:30:00','HH24:MI:SS'),
           TO_DATE('08:45:20','HH24:MI:SS'),
           TO_DATE('00:15:20','HH24:MI:SS'),
           1,
           3 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    char_id
) VALUES ( 7,
           1,
           TO_DATE('08:30:00','HH24:MI:SS'),
           TO_DATE('08:45:30','HH24:MI:SS'),
           TO_DATE('00:15:30','HH24:MI:SS'),
           3,
           4 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    char_id
) VALUES ( 8,
           1,
           TO_DATE('08:00:00','HH24:MI:SS'),
           TO_DATE('08:25:10','HH24:MI:SS'),
           TO_DATE('00:25:10','HH24:MI:SS'),
           5,
           1 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    char_id
) VALUES ( 9,
           1,
           TO_DATE('08:00:00','HH24:MI:SS'),
           TO_DATE('09:05:45','HH24:MI:SS'),
           TO_DATE('01:05:45','HH24:MI:SS'),
           7,
           2 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    char_id
) VALUES ( 10,
           1,
           TO_DATE('08:00:00','HH24:MI:SS'),
           TO_DATE('08:15:20','HH24:MI:SS'),
           TO_DATE('00:15:20','HH24:MI:SS'),
           9,
           3 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    char_id
) VALUES ( 11,
           1,
           TO_DATE('07:45:00','HH24:MI:SS'),
           TO_DATE('10:50:15','HH24:MI:SS'),
           TO_DATE('03:05:15','HH24:MI:SS'),
           1,
           4 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    char_id
) VALUES ( 12,
           1,
           TO_DATE('08:45:00','HH24:MI:SS'),
           TO_DATE('09:00:45','HH24:MI:SS'),
           TO_DATE('00:15:45','HH24:MI:SS'),
           3,
           1 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    char_id
) VALUES ( 13,
           1,
           TO_DATE('08:30:00','HH24:MI:SS'),
           TO_DATE('08:55:20','HH24:MI:SS'),
           TO_DATE('00:25:20','HH24:MI:SS'),
           5,
           2 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    char_id
) VALUES ( 14,
           1,
           TO_DATE('08:00:00','HH24:MI:SS'),
           TO_DATE('09:05:15','HH24:MI:SS'),
           TO_DATE('01:05:15','HH24:MI:SS'),
           7,
           3 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    char_id
) VALUES ( 1,
           3,
           TO_DATE('09:30:00','HH24:MI:SS'),
           TO_DATE('09:46:30','HH24:MI:SS'),
           TO_DATE('00:16:30','HH24:MI:SS'),
           9,
           4 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    char_id
) VALUES ( 3,
           2,
           TO_DATE('09:00:00','HH24:MI:SS'),
           TO_DATE('09:16:30','HH24:MI:SS'),
           TO_DATE('00:16:30','HH24:MI:SS'),
           10,
           1 );

INSERT INTO entry (
    event_id,
    entry_no,
    comp_no
) VALUES ( 10,
           2,
           11 );

INSERT INTO entry (
    event_id,
    entry_no,
    comp_no
) VALUES ( 12,
           2,
           12 );

INSERT INTO entry (
    event_id,
    entry_no,
    comp_no
) VALUES ( 5,
           2,
           11 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    char_id
) VALUES ( 5,
           3,
           TO_DATE('08:00:00','HH24:MI:SS'),
           TO_DATE('09:08:30','HH24:MI:SS'),
           TO_DATE('01:08:30','HH24:MI:SS'),
           12,
           1 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    char_id
) VALUES ( 1,
           4,
           TO_DATE('09:30:00','HH24:MI:SS'),
           TO_DATE('09:48:15','HH24:MI:SS'),
           TO_DATE('00:18:15','HH24:MI:SS'),
           13,
           2 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    char_id
) VALUES ( 1,
           5,
           TO_DATE('09:30:00','HH24:MI:SS'),
           TO_DATE('09:42:50','HH24:MI:SS'),
           TO_DATE('00:12:50','HH24:MI:SS'),
           14,
           3 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    char_id
) VALUES ( 1,
           7,
           TO_DATE('08:30:00','HH24:MI:SS'),
           TO_DATE('08:58:10','HH24:MI:SS'),
           TO_DATE('00:28:10','HH24:MI:SS'),
           15,
           3 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    char_id
) VALUES ( 3,
           3,
           TO_DATE('09:00:00','HH24:MI:SS'),
           TO_DATE('09:18:20','HH24:MI:SS'),
           TO_DATE('00:18:20','HH24:MI:SS'),
           2,
           4 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    char_id
) VALUES ( 4,
           2,
           TO_DATE('08:30:00','HH24:MI:SS'),
           TO_DATE('08:57:45','HH24:MI:SS'),
           TO_DATE('00:27:45','HH24:MI:SS'),
           4,
           4 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    char_id
) VALUES ( 6,
           2,
           TO_DATE('08:30:00','HH24:MI:SS'),
           TO_DATE('08:43:10','HH24:MI:SS'),
           TO_DATE('00:13:10','HH24:MI:SS'),
           6,
           1 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    char_id
) VALUES ( 7,
           2,
           TO_DATE('08:30:00','HH24:MI:SS'),
           TO_DATE('08:47:25','HH24:MI:SS'),
           TO_DATE('00:17:25','HH24:MI:SS'),
           8,
           2 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    char_id
) VALUES ( 10,
           3,
           TO_DATE('08:00:00','HH24:MI:SS'),
           TO_DATE('08:14:30','HH24:MI:SS'),
           TO_DATE('00:14:30','HH24:MI:SS'),
           10,
           3 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    char_id
) VALUES ( 11,
           2,
           TO_DATE('07:45:00','HH24:MI:SS'),
           TO_DATE('10:55:30','HH24:MI:SS'),
           TO_DATE('03:10:30','HH24:MI:SS'),
           3,
           4 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    char_id
) VALUES ( 12,
           3,
           TO_DATE('08:45:00','HH24:MI:SS'),
           TO_DATE('09:02:15','HH24:MI:SS'),
           TO_DATE('00:17:15','HH24:MI:SS'),
           6,
           1 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    char_id
) VALUES ( 13,
           2,
           TO_DATE('08:30:00','HH24:MI:SS'),
           TO_DATE('08:57:40','HH24:MI:SS'),
           TO_DATE('00:27:40','HH24:MI:SS'),
           8,
           2 );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    char_id
) VALUES ( 14,
           2,
           TO_DATE('08:00:00','HH24:MI:SS'),
           TO_DATE('09:08:20','HH24:MI:SS'),
           TO_DATE('01:08:20','HH24:MI:SS'),
           10,
           1 );

INSERT INTO entry (
    event_id,
    entry_no,
    comp_no
) VALUES ( 7,
           3,
           15 ); 


-- =======================================
-- TEAM
-- =======================================

INSERT INTO team (
    team_id,
    team_name,
    carn_date,
    event_id,
    entry_no
) VALUES ( 1,
           'Thunderbolts',
           TO_DATE('22/SEP/2024','DD/MON/YYYY'),
           1,
           1 );

INSERT INTO team (
    team_id,
    team_name,
    carn_date,
    event_id,
    entry_no
) VALUES ( 2,
           'Coyotes',
           TO_DATE('05/OCT/2024','DD/MON/YYYY'),
           5,
           1 );

INSERT INTO team (
    team_id,
    team_name,
    carn_date,
    event_id,
    entry_no
) VALUES ( 3,
           'Coyotes',
           TO_DATE('02/FEB/2025','DD/MON/YYYY'),
           8,
           1 );

INSERT INTO team (
    team_id,
    team_name,
    carn_date,
    event_id,
    entry_no
) VALUES ( 4,
           'Lone Wolves',
           TO_DATE('15/MAR/2025','DD/MON/YYYY'),
           10,
           1 );

INSERT INTO team (
    team_id,
    team_name,
    carn_date,
    event_id,
    entry_no
) VALUES ( 5,
           'Solo Flyers',
           TO_DATE('29/JUN/2025','DD/MON/YYYY'),
           13,
           1 );

UPDATE entry
   SET
    team_id = 1
 WHERE event_id = 1
   AND entry_no IN ( 1,
                     2,
                     3 );

UPDATE entry
   SET
    team_id = 2
 WHERE ( event_id = 5
   AND entry_no IN ( 1,
                     2,
                     3 ) )
    OR ( event_id = 7
   AND entry_no = 1 );

UPDATE entry
   SET
    team_id = 3
 WHERE event_id = 8
   AND entry_no = 1;

UPDATE entry
   SET
    team_id = 4
 WHERE event_id = 10
   AND entry_no = 1;

UPDATE entry
   SET
    team_id = 5
 WHERE event_id = 13
   AND entry_no = 1;

COMMIT;