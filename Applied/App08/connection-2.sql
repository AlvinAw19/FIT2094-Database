-- connection 2 -- T2
select * from CUSTBALANCE;

-- Task 4
update CUSTBALANCE
set cust_bal = 300
where cust_id = 2;

COMMIT;

-- Task 5
select * from CUSTBALANCE;

update CUSTBALANCE
set CUST_BAL = 600
where cust_id = 2;

COMMIT;