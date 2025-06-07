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

SELECT 
    t.team_name,
    TO_CHAR(t.carn_date, 'DD-Mon-YYYY') AS "CARNIVAL_DATE",
    (
        SELECT c1.comp_fname || ' ' || c1.comp_lname
        FROM entry e1
        JOIN competitor c1 ON e1.comp_no = c1.comp_no
        WHERE e1.team_id = t.team_id
        AND e1.entry_no = (
            SELECT MIN(e2.entry_no)
            FROM entry e2
            WHERE e2.team_id = t.team_id
        )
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
        SELECT team_name, COUNT(DISTINCT carn_date) AS team_count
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
ORDER BY t.team_name, t.carn_date;






/* (b) */
-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer






/* (c) */
-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer


