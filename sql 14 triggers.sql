-- TRIGGERS 
use bank;
select * from accounts;
-- create transactions table
create table transactions(
TransID int auto_increment primary key,
accno int not null,
transtype enum('credit', 'debit'),
amount decimal(10,2),
created_at timestamp default current_timestamp
);

-- create trogger on accounts table, whenever any transaction happends
delimiter $$
CREATE TRIGGER transaction_trigger 
 AFTER UPDATE
 ON ACCOUNTS
 FOR EACH ROW
 BEGIN
    INSERT INTO TRANSACTIONS(ACCNO, TRANSTYPE, AMOUNT)
	         VALUES(OLD.ACCNO, 
             IF(OLD.AMOUNT > NEW.AMOUNT, 'DEBIT', 'CREDIT'),
             ABS(OLD.AMOUNT - NEW.AMOUNT));
END $$
DELIMITER ;
SHOW TRIGGERS;

set sql_safe_updates = 0;
-- WHIHDRAW 1000 FROM ACCOUNR 101
update accounts set amount = amount - 1000 where accno = 101;
select * from transactions;
 
-- call transfer procedure
call transfer(101, 102, 200);
call transfer(101, 102, 200);