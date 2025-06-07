--****PLEASE ENTER YOUR DETAILS BELOW****
--T3-rm-dm.sql

--Student ID: 33520089
--Student Name: Aw Shen Yang

/* Comments for your marker:




*/

--(a)
DROP SEQUENCE competitor_seq;

CREATE SEQUENCE competitor_seq START WITH 100 INCREMENT BY 5;

DROP SEQUENCE team_seq;

CREATE SEQUENCE team_seq START WITH 100 INCREMENT BY 5;

--(b)
-- Record two competitors and create team
INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES (
    competitor_seq.NEXTVAL,
    'Keith',
    'Rose',
    'M',
    TO_DATE('1995-08-15', 'YYYY-MM-DD'),
    'keith.rose@monash.edu',
    'Y',
    '0422141112'
);

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES (
    competitor_seq.NEXTVAL,
    'Jackson',
    'Bull',
    'M',
    TO_DATE('1997-03-22', 'YYYY-MM-DD'),
    'jackson.bull@monash.edu',
    'Y',
    '0422412524'
);

-- Get carnival date for RM WINTER SERIES CAULFIELD 2025 (exact case)
INSERT INTO entry (
    event_id,
    entry_no,
    comp_no,
    char_id
) VALUES (
    (SELECT e.event_id 
     FROM event e 
     JOIN carnival c ON e.carn_date = c.carn_date
     JOIN eventtype et ON e.eventtype_code = et.eventtype_code
     WHERE c.carn_name = 'RM Winter Series Caulfield 2025'
     AND et.eventtype_code = '10K'),
    (SELECT NVL(MAX(entry_no), 0) + 1 
     FROM entry 
     WHERE event_id = (SELECT e.event_id 
                      FROM event e 
                      JOIN carnival c ON e.carn_date = c.carn_date
                      JOIN eventtype et ON e.eventtype_code = et.eventtype_code
                      WHERE c.carn_name = 'RM Winter Series Caulfield 2025'
                      AND et.eventtype_code = '10K')),
    (SELECT comp_no FROM competitor WHERE comp_phone = '0422141112'),
    (SELECT char_id FROM charity WHERE char_name = 'Salvation Army')
);

INSERT INTO entry (
    event_id,
    entry_no,
    comp_no,
    char_id
) VALUES (
    (SELECT e.event_id 
     FROM event e 
     JOIN carnival c ON e.carn_date = c.carn_date
     JOIN eventtype et ON e.eventtype_code = et.eventtype_code
     WHERE c.carn_name = 'RM Winter Series Caulfield 2025'
     AND et.eventtype_code = '10K'),
    (SELECT NVL(MAX(entry_no), 0) + 1 
     FROM entry 
     WHERE event_id = (SELECT e.event_id 
                      FROM event e 
                      JOIN carnival c ON e.carn_date = c.carn_date
                      JOIN eventtype et ON e.eventtype_code = et.eventtype_code
                      WHERE c.carn_name = 'RM Winter Series Caulfield 2025'
                      AND et.eventtype_code = '10K')),
    (SELECT comp_no FROM competitor WHERE comp_phone = '0422412524'),
    (SELECT char_id FROM charity WHERE char_name = 'RSPCA')
);

-- Create team (Super Runners) with Keith as leader
INSERT INTO team (
    team_id,
    team_name,
    carn_date,
    event_id,
    entry_no
) VALUES (
    team_seq.NEXTVAL,
    'Super Runners',
    (SELECT carn_date FROM carnival WHERE carn_name = 'RM Winter Series Caulfield 2025'),
    (SELECT e.event_id 
     FROM event e 
     JOIN carnival c ON e.carn_date = c.carn_date
     JOIN eventtype et ON e.eventtype_code = et.eventtype_code
     WHERE c.carn_name = 'RM Winter Series Caulfield 2025'
     AND et.eventtype_code = '10K'),
    (SELECT entry_no 
     FROM entry 
     WHERE comp_no = (SELECT comp_no FROM competitor WHERE comp_phone = '0422141112')
     AND event_id = (SELECT e.event_id 
                    FROM event e 
                    JOIN carnival c ON e.carn_date = c.carn_date
                    JOIN eventtype et ON e.eventtype_code = et.eventtype_code
                    WHERE c.carn_name = 'RM Winter Series Caulfield 2025'
                    AND et.eventtype_code = '10K'))
);

-- Assign team members
UPDATE entry SET team_id = team_seq.CURRVAL 
WHERE comp_no IN (
    SELECT comp_no FROM competitor 
    WHERE comp_phone IN ('0422141112', '0422412524')
)
AND event_id = (SELECT e.event_id 
                FROM event e 
                JOIN carnival c ON e.carn_date = c.carn_date
                JOIN eventtype et ON e.eventtype_code = et.eventtype_code
                WHERE c.carn_name = 'RM Winter Series Caulfield 2025'
                AND et.eventtype_code = '10K');

COMMIT;

-- (c)
-- Jackson changes to 5K run and new charity
-- First remove from 10K event
DELETE FROM entry 
WHERE comp_no = (SELECT comp_no FROM competitor WHERE comp_phone = '0422412524')
AND event_id = (SELECT e.event_id 
                FROM event e 
                JOIN carnival c ON e.carn_date = c.carn_date
                JOIN eventtype et ON e.eventtype_code = et.eventtype_code
                WHERE c.carn_name = 'RM Winter Series Caulfield 2025'
                AND et.eventtype_code = '10K');

-- Add to 5K event with new charity
INSERT INTO entry (
    event_id,
    entry_no,
    comp_no,
    char_id,
    team_id
) VALUES (
    (SELECT e.event_id 
     FROM event e 
     JOIN carnival c ON e.carn_date = c.carn_date
     JOIN eventtype et ON e.eventtype_code = et.eventtype_code
     WHERE c.carn_name = 'RM Winter Series Caulfield 2025'
     AND et.eventtype_code = '5K'),
    (SELECT NVL(MAX(entry_no), 0) + 1 
     FROM entry 
     WHERE event_id = (SELECT e.event_id 
                      FROM event e 
                      JOIN carnival c ON e.carn_date = c.carn_date
                      JOIN eventtype et ON e.eventtype_code = et.eventtype_code
                      WHERE c.carn_name = 'RM Winter Series Caulfield 2025'
                      AND et.eventtype_code = '5K')),
    (SELECT comp_no FROM competitor WHERE comp_phone = '0422412524'),
    (SELECT char_id FROM charity WHERE char_name = 'Beyond Blue'),
    (SELECT team_id FROM team WHERE team_name = 'Super Runners' 
     AND carn_date = (SELECT carn_date FROM carnival WHERE carn_name = 'RM Winter Series Caulfield 2025'))
);

COMMIT;

--(d)
-- Keith withdraws and team is disbanded

-- First, remove Jackson Bull from the team by setting his team_id to NULL
UPDATE entry SET team_id = NULL
WHERE comp_no = (SELECT comp_no FROM competitor WHERE comp_phone = '0422412524')
AND team_id = (SELECT team_id FROM team 
               WHERE team_name = 'Super Runners' 
               AND carn_date = (SELECT carn_date FROM carnival 
                               WHERE carn_name = 'RM Winter Series Caulfield 2025'));

-- Second, remove Keith Rose from the team by setting his team_id to NULL
UPDATE entry SET team_id = NULL
WHERE comp_no = (SELECT comp_no FROM competitor WHERE comp_phone = '0422141112')
AND team_id = (SELECT team_id FROM team 
               WHERE team_name = 'Super Runners' 
               AND carn_date = (SELECT carn_date FROM carnival 
                               WHERE carn_name = 'RM Winter Series Caulfield 2025'));

-- Now that no entries reference the team, it's safe to delete the team
DELETE FROM team 
WHERE team_name = 'Super Runners' 
AND carn_date = (SELECT carn_date FROM carnival WHERE carn_name = 'RM Winter Series Caulfield 2025');

-- Now delete Keith Rose's entry completely
DELETE FROM entry
WHERE comp_no = (SELECT comp_no FROM competitor WHERE comp_phone = '0422141112')
AND event_id = (SELECT e.event_id 
                FROM event e 
                JOIN carnival c ON e.carn_date = c.carn_date
                JOIN eventtype et ON e.eventtype_code = et.eventtype_code
                WHERE c.carn_name = 'RM Winter Series Caulfield 2025'
                AND et.eventtype_code = '10K');
                
COMMIT;