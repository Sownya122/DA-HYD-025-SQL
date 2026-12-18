-- VIEWS 

use it;

-- create a view with it(d1) employee
create view it_employee as 
select * from employee
where dept_id = 'd1';

-- select it employee details
select * from it_employee;

insert into employee value('e6', 'F', 'd1', 25);
select * from employee;

-- by using view update e1 salary as 45
update it_employee set salary = 45 where id = 'e1';
set sql_safe_updates = 0;

-- create view with each dept employee count, and maximum salary, minimum salary
create view department details as

