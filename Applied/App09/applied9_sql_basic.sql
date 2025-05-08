/*
Database Teaching Team
applied9_sql_basic.sql

student id: 
student name:
last modified date:

*/

/* Part A - Retrieving data from a single table */
-- A1 List all units and their details. Order the output by unit code.
select unitcode, unitname, unitdesc
from uni.unit
order by unitcode;

select *
from unit.UNIT;

-- A2 List the full student details for those students who live in Caulfield. Order the output by student id.
select *
from uni.STUDENT
where upper(STUADDRESS) like upper('%Caulfield')
order by stuid;

-- A3 List the full student details for those students who have a surname starting with the letter M. 
-- In the display, rename the columns stufname and stulname to firstname and lastname. 
-- Order the output by student id.

SELECT 
  stuid,
  stufname AS firstname,
  stulname AS lastname,
  stuaddress,
  stuphone,
  stuemail
FROM uni.STUDENT
WHERE stulname LIKE 'M%'
ORDER BY stuid;

-- A4 List the student's id, surname, first name and address for those students who have a surname 
-- starting with the letter S and first name which contains the letter i. Order the output by student id.
SELECT
    stuid,
    stufname,
    stulname,
    stuaddress
from uni.STUDENT
where upper(stulname) like 'S%' and lower(stufname) like '%i%'
order by stuid;

-- A5


-- A6 List the unit code and semester of all units that are offered in 2021. 
-- Order the output by unit code, and within a given unit code order by semester. 
-- To complete this question, you need to use the Oracle function to_char to convert the data type for the year component of the offering date into text. 
-- For example, to_char(ofyear,'yyyy') - here we are only using the year part of the date.

select unitcode, ofsemester
from uni.OFFERING
where to_char(ofyear,'yyyy') = '2021'
order by unitcode, ofsemester;

-- A7


-- A8. List the student id, unit code and mark for those students who have failed any unit in semester 2 of 2021 
-- (a fail is where the mark < 50). Order the output by student id then order by unit code.
select stuid, unitcode, enrolmark
from uni.ENROLMENT
where enrolmark < 50 and OFSEMESTER = 2 and to_char(OFYEAR,'yyyy') = '2021'
order by stuid, unitcode;

-- A9 List the student id for all students who have no mark and no grade in FIT3176 in semester 1 of 2020. 
-- Order the output by student id.
select * from uni.ENROLENT join uni.STUDENT using (stuid);

-- Natural join
select * from uni.ENROLMENT natural join uni.STUDENT;

-- join on 
select * from uni.student s join uni.enrolment e on s.stuid = e.stuid;


/* Part B - Retrieving data from multiple tables */

-- B1 List all the unit codes, semesters and name of chief examiners 
-- (ie. the staff who is responsible for the unit) for all the units that are offered in 2021. 
-- Order the output by semester then by unit code.

-- 1. from
-- 2. where
-- 3. group by and having
-- 4. select
-- 5. order by

SELECT 
  unitcode,
  ofsemester,
  stafffname || ' ' || stafflname AS "Staff Name"
FROM 
  uni.staff s
JOIN 
  uni.offering o ON o.staffid = s.staffid
WHERE 
  TO_CHAR(ofyear, 'YYYY') = '2021'
ORDER BY 
  ofsemester, unitcode;

-- B2


-- B3. List the student id, student name (firstname and surname) as one attribute and the unit name of all enrolments 
-- for semester 1 of 2021. Order the output by unit name, within a given unit name, order by student id.
SELECT 
  s.stuid, 
  s.stufname || ' ' || s.stulname AS "Student Name", 
  u.unitname
FROM 
  uni.student s
JOIN 
  uni.enrolment e ON s.stuid = e.stuid
JOIN 
  uni.unit u ON u.unitcode = e.unitcode
WHERE 
  TO_CHAR(e.ofyear, 'YYYY') = '2021' 
  AND e.ofsemester = 1
ORDER BY 
  u.unitname, s.stuid;

-- B4


-- B5


-- B6 Create a study statement for Brier Kilgour. A study statement contains unit code, unit name, semester and year 
-- the study was attempted, the mark and grade. If the mark and/or grade is unknown, 
-- show the mark and/or grade as ‘N/A’. Sort the list by year, then by semester and unit code. 
-- You may assume that there is only one student named Brier Kilgour.
select *
from uni.student s join uni.enrolment e on s.stuid = e.STUID
join uni.unit u on u.unitcode = e.UNITCODE
where upper(s.stuffname) = 'BRIER KILGOUR'
and upper(s.stulname) = 'KILGOUR';

-- B7


-- B8


-- B9


-- B10
