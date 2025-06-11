--****PLEASE ENTER YOUR DETAILS BELOW****
--T4-rm-mods.sql

--Student ID: 33520089
--Student Name: Aw Shen Yang

/* Comments for your marker:

Jackson Bull was inserted as a test case to demonstrate support for multiple charities with percentage allocations.

*/

--(a)
ALTER TABLE competitor ADD (
    comp_completed_events_count NUMBER(3) DEFAULT 0
);

COMMENT ON COLUMN competitor.comp_completed_events_count IS
    'the number of completed events for each competitor';

UPDATE competitor c
   SET
    comp_completed_events_count = (
        SELECT COUNT(*)
          FROM entry e
         WHERE e.comp_no = c.comp_no
           AND e.entry_finishtime IS NOT NULL
    );

COMMIT;

desc competitor;

SELECT *
  FROM competitor;

--(b)
DROP TABLE entry_charity CASCADE CONSTRAINTS PURGE;

CREATE TABLE entry_charity (
    event_id      NUMBER(6) NOT NULL,
    entry_no      NUMBER(5) NOT NULL,
    char_id       NUMBER(3) NOT NULL,
    ec_percentage NUMBER(3) NOT NULL,
    CONSTRAINT entry_charity_pk PRIMARY KEY ( event_id,
                                              entry_no,
                                              char_id ),
    CONSTRAINT entry_charity_entry_fk
        FOREIGN KEY ( event_id,
                      entry_no )
            REFERENCES entry ( event_id,
                               entry_no ),
    CONSTRAINT entry_charity_charity_fk FOREIGN KEY ( char_id )
        REFERENCES charity ( char_id ),
    CONSTRAINT entry_charity_percent_chk CHECK ( ec_percentage BETWEEN 0 AND 100 )
);

COMMENT ON TABLE entry_charity IS
    'Links entries to multiple charities with percentage allocations';
COMMENT ON COLUMN entry_charity.event_id IS
    'Event identifier';
COMMENT ON COLUMN entry_charity.entry_no IS
    'Entry number';
COMMENT ON COLUMN entry_charity.char_id IS
    'Charity identifier';
COMMENT ON COLUMN entry_charity.ec_percentage IS
    'Percentage of funds allocated to this charity (0-100)';

INSERT INTO entry_charity (
    event_id,
    entry_no,
    char_id,
    ec_percentage
)
    SELECT event_id,
           entry_no,
           char_id,
           100
      FROM entry
     WHERE char_id IS NOT NULL;

ALTER TABLE entry DROP COLUMN char_id;

DELETE FROM entry_charity
 WHERE ( event_id,
         entry_no ) IN (
    SELECT e.event_id,
           e.entry_no
      FROM entry e
      JOIN competitor comp
    ON e.comp_no = comp.comp_no
      JOIN event ev
    ON e.event_id = ev.event_id
      JOIN carnival c
    ON ev.carn_date = c.carn_date
     WHERE comp.comp_phone = '0422412524'
       AND UPPER(c.carn_name) = UPPER('RM Winter Series Caulfield 2025')
       AND UPPER(ev.eventtype_code) = UPPER('5K')
);

INSERT INTO entry_charity (
    event_id,
    entry_no,
    char_id,
    ec_percentage
) VALUES ( (
    SELECT e.event_id
      FROM event e
      JOIN carnival c
    ON e.carn_date = c.carn_date
     WHERE UPPER(c.carn_name) = UPPER('RM Winter Series Caulfield 2025')
       AND UPPER(e.eventtype_code) = UPPER('5K')
),
           (
               SELECT entry_no
                 FROM entry e
                 JOIN competitor comp
               ON e.comp_no = comp.comp_no
                WHERE comp.comp_phone = '0422412524'
           ),
           (
               SELECT char_id
                 FROM charity
                WHERE UPPER(char_name) = UPPER('RSPCA')
           ),
           70 );

INSERT INTO entry_charity (
    event_id,
    entry_no,
    char_id,
    ec_percentage
) VALUES ( (
    SELECT e.event_id
      FROM event e
      JOIN carnival c
    ON e.carn_date = c.carn_date
     WHERE UPPER(c.carn_name) = UPPER('RM Winter Series Caulfield 2025')
       AND UPPER(e.eventtype_code) = UPPER('5K')
),
           (
               SELECT entry_no
                 FROM entry e
                 JOIN competitor comp
               ON e.comp_no = comp.comp_no
                WHERE comp.comp_phone = '0422412524'
           ),
           (
               SELECT char_id
                 FROM charity
                WHERE UPPER(char_name) = UPPER('Beyond Blue')
           ),
           30 );

COMMIT;

DESC entry;
DESC entry_charity;

SELECT e.event_id,
       e.entry_no,
       comp.comp_fname
       || ' '
       || comp.comp_lname AS competitor,
       ch.char_name AS charity,
       ec.ec_percentage || '%' AS percentage
  FROM entry_charity ec
  JOIN entry e
ON ec.event_id = e.event_id
   AND ec.entry_no = e.entry_no
  JOIN competitor comp
ON e.comp_no = comp.comp_no
  JOIN charity ch
ON ec.char_id = ch.char_id
 ORDER BY e.event_id,
          e.entry_no,
          ec.ec_percentage DESC;