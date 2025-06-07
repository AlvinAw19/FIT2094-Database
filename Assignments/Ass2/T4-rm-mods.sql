--****PLEASE ENTER YOUR DETAILS BELOW****
--T4-rm-mods.sql

--Student ID: 33520089
--Student Name: Aw Shen Yang

/* Comments for your marker:




*/

--(a)
ALTER TABLE competitor
    ADD (
        comp_completed_events_count NUMBER(3) DEFAULT 0
    );

COMMENT ON COLUMN competitor.comp_completed_events_count 
    IS 'the number of completed events for each competitor';

UPDATE competitor c
SET comp_completed_events_count = (
    SELECT COUNT(*)
    FROM entry e
    WHERE e.comp_no = c.comp_no
    AND e.entry_finishtime IS NOT NULL
);

COMMIT;

desc competitor;

select 
    *
FROM
    competitor;

--(b)
