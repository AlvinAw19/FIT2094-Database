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
INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( competitor_seq.NEXTVAL,
           'Keith',
           'Rose',
           'M',
           TO_DATE('1995-08-15','YYYY-MM-DD'),
           'keith.rose@monash.edu',
           'Y',
           '0422141112' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( competitor_seq.NEXTVAL,
           'Jackson',
           'Bull',
           'M',
           TO_DATE('1997-03-22','YYYY-MM-DD'),
           'jackson.bull@monash.edu',
           'Y',
           '0422412524' );

INSERT INTO entry (
    event_id,
    entry_no,
    comp_no,
    char_id
) VALUES ( (
    SELECT e.event_id
      FROM event e
      JOIN carnival c
    ON e.carn_date = c.carn_date
      JOIN eventtype et
    ON e.eventtype_code = et.eventtype_code
     WHERE upper(c.carn_name) = upper('RM Winter Series Caulfield 2025')
       AND upper(et.eventtype_code) = upper('10K')
),
           (
               SELECT nvl(
                   max(entry_no),
                   0
               ) + 1
                 FROM entry
                WHERE event_id = (
                   SELECT e.event_id
                     FROM event e
                     JOIN carnival c
                   ON e.carn_date = c.carn_date
                     JOIN eventtype et
                   ON e.eventtype_code = et.eventtype_code
                    WHERE upper(c.carn_name) = upper('RM Winter Series Caulfield 2025'
                    )
                      AND upper(et.eventtype_code) = upper('10K')
               )
           ),
           (
               SELECT comp_no
                 FROM competitor
                WHERE comp_phone = '0422141112'
           ),
           (
               SELECT char_id
                 FROM charity
                WHERE upper(char_name) = upper('Salvation Army')
           ) );

INSERT INTO entry (
    event_id,
    entry_no,
    comp_no,
    char_id
) VALUES ( (
    SELECT e.event_id
      FROM event e
      JOIN carnival c
    ON e.carn_date = c.carn_date
      JOIN eventtype et
    ON e.eventtype_code = et.eventtype_code
     WHERE upper(c.carn_name) = upper('RM Winter Series Caulfield 2025')
       AND upper(et.eventtype_code) = upper('10K')
),
           (
               SELECT nvl(
                   max(entry_no),
                   0
               ) + 1
                 FROM entry
                WHERE event_id = (
                   SELECT e.event_id
                     FROM event e
                     JOIN carnival c
                   ON e.carn_date = c.carn_date
                     JOIN eventtype et
                   ON e.eventtype_code = et.eventtype_code
                    WHERE upper(c.carn_name) = upper('RM Winter Series Caulfield 2025'
                    )
                      AND upper(et.eventtype_code) = upper('10K')
               )
           ),
           (
               SELECT comp_no
                 FROM competitor
                WHERE comp_phone = '0422412524'
           ),
           (
               SELECT char_id
                 FROM charity
                WHERE upper(char_name) = upper('RSPCA')
           ) );

INSERT INTO team (
    team_id,
    team_name,
    carn_date,
    event_id,
    entry_no
) VALUES ( team_seq.NEXTVAL,
           'Super Runners',
           (
               SELECT carn_date
                 FROM carnival
                WHERE upper(carn_name) = upper('RM Winter Series Caulfield 2025')
           ),
           (
               SELECT e.event_id
                 FROM event e
                 JOIN carnival c
               ON e.carn_date = c.carn_date
                 JOIN eventtype et
               ON e.eventtype_code = et.eventtype_code
                WHERE upper(c.carn_name) = upper('RM Winter Series Caulfield 2025')
                  AND upper(et.eventtype_code) = upper('10K')
           ),
           (
               SELECT entry_no
                 FROM entry
                WHERE comp_no = (
                       SELECT comp_no
                         FROM competitor
                        WHERE comp_phone = '0422141112'
                   )
                  AND event_id = (
                   SELECT e.event_id
                     FROM event e
                     JOIN carnival c
                   ON e.carn_date = c.carn_date
                     JOIN eventtype et
                   ON e.eventtype_code = et.eventtype_code
                    WHERE upper(c.carn_name) = upper('RM Winter Series Caulfield 2025'
                    )
                      AND upper(et.eventtype_code) = upper('10K')
               )
           ) );

UPDATE entry
   SET
    team_id = team_seq.CURRVAL
 WHERE comp_no IN (
    SELECT comp_no
      FROM competitor
     WHERE comp_phone IN ( '0422141112',
                           '0422412524' )
)
   AND event_id = (
    SELECT e.event_id
      FROM event e
      JOIN carnival c
    ON e.carn_date = c.carn_date
      JOIN eventtype et
    ON e.eventtype_code = et.eventtype_code
     WHERE upper(c.carn_name) = upper('RM Winter Series Caulfield 2025')
       AND upper(et.eventtype_code) = upper('10K')
);

COMMIT;

-- (c)
DELETE FROM entry
 WHERE comp_no = (
        SELECT comp_no
          FROM competitor
         WHERE comp_phone = '0422412524'
    )
   AND event_id = (
    SELECT e.event_id
      FROM event e
      JOIN carnival c
    ON e.carn_date = c.carn_date
      JOIN eventtype et
    ON e.eventtype_code = et.eventtype_code
     WHERE upper(c.carn_name) = upper('RM Winter Series Caulfield 2025')
       AND upper(et.eventtype_code) = upper('10K')
);

INSERT INTO entry (
    event_id,
    entry_no,
    comp_no,
    char_id,
    team_id
) VALUES ( (
    SELECT e.event_id
      FROM event e
      JOIN carnival c
    ON e.carn_date = c.carn_date
      JOIN eventtype et
    ON e.eventtype_code = et.eventtype_code
     WHERE upper(c.carn_name) = upper('RM Winter Series Caulfield 2025')
       AND upper(et.eventtype_code) = upper('5K')
),
           (
               SELECT nvl(
                   max(entry_no),
                   0
               ) + 1
                 FROM entry
                WHERE event_id = (
                   SELECT e.event_id
                     FROM event e
                     JOIN carnival c
                   ON e.carn_date = c.carn_date
                     JOIN eventtype et
                   ON e.eventtype_code = et.eventtype_code
                    WHERE upper(c.carn_name) = upper('RM Winter Series Caulfield 2025'
                    )
                      AND et.eventtype_code = '5K'
               )
           ),
           (
               SELECT comp_no
                 FROM competitor
                WHERE comp_phone = '0422412524'
           ),
           (
               SELECT char_id
                 FROM charity
                WHERE upper(char_name) = upper('Beyond Blue')
           ),
           (
               SELECT team_id
                 FROM team
                WHERE upper(team_name) = upper('Super Runners')
                  AND carn_date = (
                   SELECT carn_date
                     FROM carnival
                    WHERE upper(carn_name) = upper('RM Winter Series Caulfield 2025')
               )
           ) );

COMMIT;

--(d)
UPDATE entry
   SET
    team_id = NULL
 WHERE comp_no = (
        SELECT comp_no
          FROM competitor
         WHERE comp_phone = '0422412524'
    )
   AND team_id = (
    SELECT team_id
      FROM team
     WHERE upper(team_name) = upper('Super Runners')
       AND carn_date = (
        SELECT carn_date
          FROM carnival
         WHERE upper(carn_name) = upper('RM Winter Series Caulfield 2025')
    )
);

UPDATE entry
   SET
    team_id = NULL
 WHERE comp_no = (
        SELECT comp_no
          FROM competitor
         WHERE comp_phone = '0422141112'
    )
   AND team_id = (
    SELECT team_id
      FROM team
     WHERE upper(team_name) = upper('Super Runners')
       AND carn_date = (
        SELECT carn_date
          FROM carnival
         WHERE upper(carn_name) = upper('RM Winter Series Caulfield 2025')
    )
);

DELETE FROM team
 WHERE team_name = 'Super Runners'
   AND carn_date = (
    SELECT carn_date
      FROM carnival
     WHERE upper(carn_name) = upper('RM Winter Series Caulfield 2025')
);

DELETE FROM entry
 WHERE comp_no = (
        SELECT comp_no
          FROM competitor
         WHERE comp_phone = '0422141112'
    )
   AND event_id = (
    SELECT e.event_id
      FROM event e
      JOIN carnival c
    ON e.carn_date = c.carn_date
      JOIN eventtype et
    ON e.eventtype_code = et.eventtype_code
     WHERE upper(c.carn_name) = upper('RM Winter Series Caulfield 2025')
       AND et.eventtype_code = '10K'
);

COMMIT;