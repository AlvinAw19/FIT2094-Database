-- 1. Find the maximum mark for FIT9136 in semester 2, 2019.

-- 2. Find the average mark for FIT2094 in semester 2, 2020. 
-- Show the average mark with two decimal places. Name the output column as average_mark.
SELECT TO_CHAR(AVG(ENROLMARK), '990.00') AS average_mark
FROM UNI.ENROLMENT
WHERE UPPER(UNITCODE) = 'FIT2094'
AND OFSEMESTER = 2
AND EXTRACT(YEAR FROM OFYEAR) = 2020;

-- 3.List the average mark for each offering of FIT9136. 
-- A unit offering is an instance of a particular unit in a particular semester - 
-- for example FIT1045 offered in semester 1 of 2019 - is a unit offering. 
-- In the listing, include the year and semester number. Sort the result according to the year then the semester.

select 
    AVG(enrolmark), 
    to_char(ofyear, 'yyyy') as YEAR, 
    ofsemester 
from 
    uni.enrolment 
where 
    upper(unitcode) = 'FIT9136'
group by
    to_char(OFYEAR, 'yyyy'),
    OFSEMESTER
order by year, OFSEMESTER;


-- 7. Find the total number of prerequisite units for each unit which has prerequisites. 
-- In the list, include the unit code for which the count is applicable. Order the list by unit code.

select UNITCODE, count(PREREQUNITCODE) as number_of_prereq from uni.prereq group by unitcode order by unitcode;


-- Find the oldest student/s in FIT9132. 
-- Display the student’s id, full name and the date of birth. 
-- Sort the list by student id.
SELECT
    E.STUID,
    STUFNAME
    || ''
    || STULNAME                   AS FULLNAME,
    TO_CHAR(STUDOB, 'dd/mm/yyyy') AS DOB
FROM
         UNI.STUDENT S
    JOIN UNI.ENROLMENT E ON S.STUID = E.STUID
WHERE
        UPPER(UNITCODE) = 'FIT9132'
    AND STUDOB = (
        SELECT
            MIN(STUDOB)
        FROM
                 UNI.STUDENT S
            JOIN UNI.ENROLMENT E ON S.STUID = E.STUID
        WHERE
            UPPER(UNITCODE) = 'FIT9132'
    )
ORDER BY
    STUID;




-- god tips 
-- 1. identify which table or tables we will use?
-- 2. select * statement
-- 3. where clause (reduce the number of rows)
-- 4. select clause (reduce the number of colums)
-- 5. group by clause for all of non-aggregated columns
-- 6. having clause (conditions for the group)
-- 7. order by clause

-- a. do we need to do the order by?
-- b. is there any missing column or table alias?
-- c. is the format correctly?
-- d. any missing upper or lower functions? (if string must use)