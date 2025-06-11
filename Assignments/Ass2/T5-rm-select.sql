/*****PLEASE ENTER YOUR DETAILS BELOW*****/
--T5-rm-select.sql

--Student ID: 33520089
--Student Name: Aw Shen Yang


/* Comments for your marker:




*/


/* (a) */
-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer

SELECT t.team_name,
       to_char(
           t.carn_date,
           'DD-Mon-YYYY'
       ) AS "CARNIVAL_DATE",
       (
           SELECT full_name
             FROM (
               SELECT c1.comp_fname
                      || ' '
                      || c1.comp_lname AS full_name
                 FROM entry e1
                 JOIN competitor c1
               ON e1.comp_no = c1.comp_no
                WHERE e1.team_id = t.team_id
                  AND e1.entry_no = (
                   SELECT MIN(e2.entry_no)
                     FROM entry e2
                    WHERE e2.team_id = t.team_id
               )
           )
            WHERE ROWNUM = 1
       ) AS "TEAMLEADER",
       (
           SELECT COUNT(*)
             FROM entry e3
            WHERE e3.team_id = t.team_id
              AND e3.entry_finishtime IS NOT NULL
       ) AS "TEAM_NO_MEMBERS"
  FROM team t
 WHERE t.team_name IN (
    SELECT team_name
      FROM (
        SELECT team_name,
               COUNT(DISTINCT carn_date) AS team_count
          FROM team
         GROUP BY team_name
    )
     WHERE team_count = (
        SELECT MAX(team_count)
          FROM (
            SELECT COUNT(DISTINCT carn_date) AS team_count
              FROM team
             GROUP BY team_name
        )
    )
)
 ORDER BY t.team_name,
          t.carn_date;



/* (b) */
-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer

SELECT et.eventtype_desc AS "Event",
       c.carn_name
       || ' held '
       || to_char(
           c.carn_date,
           'Dy DD-Mon-YYYY'
       ) AS "Carnival",
       to_char(
           e.entry_elapsedtime,
           'HH24:MI:SS'
       ) AS "Current Record",
       to_char(
           comp.comp_no,
           'FM00000'
       )
       || ' '
       || comp.comp_fname
       || ' '
       || comp.comp_lname AS "Competitor No and Name",
       to_char(floor(months_between(
           ev.carn_date,
           comp.comp_dob
       ) / 12)) AS "Age at Carnival"
  FROM (
    SELECT e.event_id,
           e.entry_no,
           e.entry_elapsedtime
      FROM entry e
      JOIN event ev
    ON e.event_id = ev.event_id
     WHERE e.entry_elapsedtime IS NOT NULL
       AND ( ev.eventtype_code,
             e.entry_elapsedtime ) IN (
        SELECT ev2.eventtype_code,
               MIN(e2.entry_elapsedtime)
          FROM entry e2
          JOIN event ev2
        ON e2.event_id = ev2.event_id
         WHERE e2.entry_elapsedtime IS NOT NULL
         GROUP BY ev2.eventtype_code
    )
) fastest
  JOIN entry e
ON fastest.event_id = e.event_id
   AND fastest.entry_no = e.entry_no
  JOIN event ev
ON e.event_id = ev.event_id
  JOIN eventtype et
ON ev.eventtype_code = et.eventtype_code
  JOIN carnival c
ON ev.carn_date = c.carn_date
  JOIN competitor comp
ON e.comp_no = comp.comp_no
 ORDER BY et.eventtype_desc,
          comp.comp_no;





/* (c) */
-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer

SELECT c.carn_name AS "Carnival Name",
       to_char(
           c.carn_date,
           'DD-Mon-YYYY'
       ) AS "Carnival Date",
       et.eventtype_desc AS "Event Description",
       CASE
           WHEN COUNT(e.entry_no) = 0 THEN
               'Not offered'
           ELSE
               lpad(
                   to_char(count(e.entry_no)),
                   25
               )
       END AS "Number of Entries",
       CASE
           WHEN COUNT(e.entry_no) = 0 THEN
               ' '
           ELSE
               lpad(
                   to_char(round(100 * count(e.entry_no) / total.total_entries)),
                   25
               )
       END AS "% of Carnival Entries"
  FROM carnival c
  JOIN event ev
ON c.carn_date = ev.carn_date
  JOIN eventtype et
ON ev.eventtype_code = et.eventtype_code
  LEFT JOIN entry e
ON ev.event_id = e.event_id
  JOIN (
    SELECT ev.carn_date,
           COUNT(e.entry_no) AS total_entries
      FROM event ev
      JOIN entry e
    ON ev.event_id = e.event_id
     GROUP BY ev.carn_date
) total
ON c.carn_date = total.carn_date
 GROUP BY c.carn_name,
          c.carn_date,
          et.eventtype_desc,
          total.total_entries
 ORDER BY c.carn_date,
          COUNT(e.entry_no) DESC,
          et.eventtype_desc;