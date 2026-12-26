create database bank;

use bank;
create table accounts(
accno int,
name varchar(40),
amount int
);

insert into accounts(accno, name, amount)
values(101, 'raju', 5000), (102, 'Mahi', 2000), (103, 'Vignesh', 10000);

select * from accounts;

set sql_safe_updates = 0;
-- start transaction
start transaction;

-- debit operation 
update accounts set amount = amount - 3000 where accno = 103;

-- credit operation
update accounts set amount = amount + 3000 where accno = 101;
select * from accounts;

rollback;

commit;
 
 -- transfer 1000 to mahi and vignesh from raju
 
 -- start transaction
start transaction;

-- debit operation 
update accounts set amount = amount - 1000 where accno = 101;

-- credit operation
update accounts set amount = amount + 1000 where accno = 102;
select * from accounts;
savepoint sp1;

-- debit operation 
update accounts set amount = amount - 1000 where accno = 101;

-- credit operation
update accounts set amount = amount + 1000 where accno = 103;

-- after the operations wither we will do commit or roollback

rollback;

rollback to sp1;