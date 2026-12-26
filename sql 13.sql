use bank;
select * from accounts;

-- create a procedure whithout parameters
delimiter //
create procedure get_accounts()
begin
     select * from accounts;
end //
delimiter ;

-- call procedure
call get_accounts();

-- create procedure, that should return the records which is morethan some 'x' amount
delimiter // 
create procedure get_high_balance_Accounts(in val int)
begin
    select * from accounts where amount > val;
end //
delimiter ;

 -- call procedure
 call get_high_balance_Accounts(5000);
 call get_high_balance_Accounts(2000);
 
 -- create procedure out procedure
  -- return the total account count
 delimiter // 
create procedure total_accounts(out count int)
begin
    select count(*) into count from  accounts;
end //
delimiter ;

-- call procedure
set @total = 0;   -- inistalizing variable
call total_accounts(@total);
select @total; -- select data from variable
  
-- create procedure to find the accounts count, those accounts amount is morethan some 'x' amount
delimiter // 
create procedure total_amounts(in x int, out y int)
begin
     select count(*) from accounts where amount > x;
end //
delimiter ;

set@total = 0;
call total_amounts(4000,@total); 
select @total;

-----
delimiter // 
create procedure count_amounts(in x int, out count int)
begin
     select count(*) into count from accounts where amount > x;
end //
delimiter ;

select * from accounts;

set@total = 0;
call count_amounts(4000,@total); 
select @total;

-- use it company
use it;
select * from employee;

delimiter //
create procedure dept_emp_count(in dept_name varchar(20), out count int)
begin
    select count(*) into count from employee where dept_id = dept_name;
end //
delimiter ;

-- set variable
set @total = 0;
call dept_emp_count('d2', @total);
select @total;

select dept_id, count(*) from employee
group by dept_id
having count(*) > @total;

use bank;
select * from accounts;
-- create a procedure to transfer amount
delimiter // 
create procedure transfer(in sender int, in reciver int, in transfer_amount int)
begin
   -- declare variable
   declare row1 int default 0;
   declare row2 int default 0;
   
    start transaction;
    -- debt operation
    update accounts set amount = amount - transfer_Amount where accno = sender and amount > transfer_amount;
    
     set row1 = row_count();
    
    -- credit operation
     update accounts set amount = amount + transfer_Amount where accno = receiver;
     -- update declare variable values
     set row2 = row_count();
     
     if row1 = 1 and row2 = 1 then
         commit;
	 else
       rollback;
	end if;
end //
delimiter ;
     
use bank;
delimiter //
create procedure finding_number(in x int)
begin
	if x > 0 then 
        select 'Positive' as result;
	elseif x< 0 then 
		select 'negative' as result;
    else
		select 'zero' as result;
    end if;
end //
delimiter ;
call finding_number(0)


