drop table custbalance cascade constraints purge;

create table custbalance (
    cust_id number(3) not null,
    cust_bal number(4) not null,
    CONSTRAINT custbal_pk PRIMARY KEY (cust_id)
);

select * from CUSTBALANCE;

insert into CUSTBALANCE values(1, 100);
insert into CUSTBALANCE values(2, 200);

COMMIT;


-- Task 3

update CUSTBALANCE
set cust_bal = 110
where cust_id = 1;

COMMIT;

-- Task 4
update CUSTBALANCE
set cust_bal = 150
where cust_id = 2;

COMMIT;

select * from CUSTBALANCE;

-- Task 5
update CUSTBALANCE
set cust_bal = 400
where cust_id = 1;

commit;