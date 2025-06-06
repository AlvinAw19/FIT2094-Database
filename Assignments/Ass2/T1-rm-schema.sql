/*****PLEASE ENTER YOUR DETAILS BELOW*****/
--T1-rm-schema.sql

--Student ID: 33520089
--Student Name: Aw Shen Yang

/* Comments for your marker:




*/

/* drop table statements - do not remove*/
SET ECHO ON
SPOOL assignment2_task1_output.txt


DROP TABLE competitor CASCADE CONSTRAINTS PURGE;

DROP TABLE entry CASCADE CONSTRAINTS PURGE;

DROP TABLE team CASCADE CONSTRAINTS PURGE;

/* end of drop table statements*/

-- Task 1 Add Create table statements for the Missing TABLES below.
-- Ensure all column comments, and constraints (other than FK's)are included.
-- FK constraints are to be added at the end of this script

-- COMPETITOR
CREATE TABLE competitor (
    comp_no         NUMBER(5) NOT NULL,
    comp_fname      VARCHAR2(30),
    comp_lname      VARCHAR(30),
    comp_gender     CHAR(1) NOT NULL,
    comp_dob        DATE NOT NULL,
    comp_email      VARCHAR2(50) NOT NULL,
    comp_unistatus  CHAR(1) NOT NULL,
    comp_phone      CHAR(10) NOT NULL
);

COMMENT ON COLUMN competitor.comp_no IS 
    'Competitor Number';

COMMENT ON COLUMN competitor.comp_fname IS
    'Competitor First Name';

COMMENT ON COLUMN competitor.comp_lname IS
    'Competitor Last Name';

COMMENT ON COLUMN competitor.comp_gender IS
    'Competitor Gender';

COMMENT ON COLUMN competitor.comp_dob IS
    'Competitor Date of Birth';

COMMENT ON COLUMN competitor.comp_email IS
    'Competitor Email Address';

COMMENT ON COLUMN competitor.comp_unistatus IS
    'Competitor University Status';

COMMENT ON COLUMN competitor.comp_phone IS
    'Competitor Phone Number';

--ENTRY
CREATE TABLE entry (
    event_id            NUMBER(6) NOT NULL,
    entry_no            NUMBER(5) NOT NULL,
    entry_starttime     DATE,
    entry_finishtime    DATE,
    entry_elapsedtime   DATE,
    comp_no             NUMBER(5) NOT NULL,
    team_id             NUMBER(3),
    char_id             NUMBER(3)
);

COMMENT ON COLUMN entry.event_id IS
    'Event Identifier';

COMMENT ON COLUMN entry.entry_no IS
    'Entry Number';

COMMENT ON COLUMN entry.entry_starttime IS
    'Entry Start Time';

COMMENT ON COLUMN entry.entry_finishtime IS
    'Entry Finish Time';

COMMENT ON COLUMN entry.entry_elapsedtime IS
    'Entry Elapsed Time';

COMMENT ON COLUMN entry.comp_no IS
    'Competitor Number';

COMMENT ON COLUMN entry.team_id IS
    'Team Identifier';

COMMENT ON COLUMN entry.char_id IS
    'Charity Identifier';

--TEAM
CREATE TABLE team (
    team_id     NUMBER(3) NOT NULL,
    team_name   VARCHAR2(30) NOT NULL,
    carn_date   DATE NOT NULL,
    event_id    NUMBER(6) NOT NULL,
    entry_no    NUMBER(5) NOT NULL
);

COMMENT ON COLUMN team.team_id IS
    'Team Identifier';

COMMENT ON COLUMN team.team_name IS
    'Team Name';

COMMENT ON COLUMN team.carn_date IS
    'Carnival Date';

COMMENT ON COLUMN team.event_id IS
    'Event Identifier';

COMMENT ON COLUMN team.entry_no IS
    'Entry Number';
    

-- Add all missing FK Constraints below here
spool OFF
set echo off
