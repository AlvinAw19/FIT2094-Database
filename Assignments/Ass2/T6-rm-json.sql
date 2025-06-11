/*****PLEASE ENTER YOUR DETAILS BELOW*****/
--T6-rm-json.sql

--Student ID: 33520089
--Student Name: Aw Shen Yang


/* Comments for your marker:




*/

SELECT
    JSON_OBJECT(
        '_id' VALUE t.team_id,
                'carn_name' VALUE c.carn_name,
                'carn_date' VALUE to_char(
            c.carn_date,
            'DD-Mon-YYYY'
        ),
                'team_name' VALUE t.team_name,
                'team_leader' VALUE(
            SELECT
                JSON_OBJECT(
                    'name' VALUE TRIM(c1.comp_fname
                                      || ' '
                                      || c1.comp_lname),
                            'phone' VALUE c1.comp_phone,
                            'email' VALUE c1.comp_email
                )
              FROM entry e1
              JOIN competitor c1
            ON e1.comp_no = c1.comp_no
             WHERE e1.team_id = t.team_id
               AND e1.entry_no =(
                SELECT MIN(e2.entry_no)
                  FROM entry e2
                 WHERE e2.team_id = t.team_id
            )
             AND ROWNUM = 1
        ),
                'team_no_of_member' VALUE(
            SELECT COUNT(*)
              FROM entry e3
             WHERE e3.team_id = t.team_id
        ),
                'team_members' VALUE JSON_ARRAYAGG(
            JSON_OBJECT(
                'competitor_name' VALUE TRIM(nvl(
                    c.comp_fname
                    || ' '
                    || c.comp_lname,
                    '-'
                )),
                        'competitor_phone' VALUE c.comp_phone,
                        'event_type' VALUE et.eventtype_desc,
                        'entry_no' VALUE e.entry_no,
                        'starttime' VALUE nvl(
                    to_char(
                        e.entry_starttime,
                        'HH24:MI:SS'
                    ),
                    '-'
                ),
                        'finishtime' VALUE nvl(
                    to_char(
                        e.entry_finishtime,
                        'HH24:MI:SS'
                    ),
                    '-'
                ),
                        'elapsedtime' VALUE nvl(
                    to_char(
                        e.entry_elapsedtime,
                        'HH24:MI:SS'
                    ),
                    '-'
                )
            )
        )
    )
  FROM team t
  JOIN carnival c
ON t.carn_date = c.carn_date
  JOIN entry e
ON t.team_id = e.team_id
  JOIN competitor c
ON e.comp_no = c.comp_no
  JOIN event ev
ON e.event_id = ev.event_id
  JOIN eventtype et
ON ev.eventtype_code = et.eventtype_code
 GROUP BY t.team_id,
          c.carn_name,
          c.carn_date,
          t.team_name
 ORDER BY t.team_id;