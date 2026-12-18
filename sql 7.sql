use it;
select * from employee;
-- return it department from employees
show tables;
select * from department
where d_name = "IT";

-- return employees whose salary is greater than average salary of employees
select * from employee 
where salary > (select avg(salary) from employee); 

-- return the department whose total count is more then the d2 department employee count 
select * from department;
select dept_id,count(*) from employee
group by dept_id
having count(*) >
(select count(*) from employee
where dept_id = 'd2');

-- return the depts which is average salary is morethan 30k
select dept_id, avg(salary) from employee
group by dept_id
having avg(salary) > 30;

-- derived table or temporary table
select dept_id, avg(salary) as avg_salary from employee
group by dept_id;

select * from (select dept_id, avg(salary) as avg_salary from employee
group by dept_id) as dept_Avg_salary
where avg_salary > 30;

-- subquery in select clause
select (select count(*) from employee) as total_count;

-- return employee details those we are belongs tp 102 dept, (along with dept name)
select * from dept;
select * from employee;
select id, name, dept_name from employee e
inner join dept d
on employee.dept_id = d.id
where d.id = (select dept_id from employee where e.id = 'e1');

select * from employee where dept_id = (select dept_id from employees where dept_id = '102');

-- return the employee details those are belongs to 'e1' dept , except 'e1'
select id, name, dept_id from employee
where dept_id = (select dept_id from employee where id = 'e1') and id != 'e1';

-- select maximum salary
select max(salary) from employee;

-- select maximum salary employee details
select * from employee
order by salary desc
limit 1;

select * from employee
where salary =(select max(salary) from employee);
update employee set salary = 35 where id = 'e1';
set sql_safe_updates=0;
select * from employee;

-- multi row subqueries
-- return thr employee details those salary is greater than ant one of sales dept employees salary
select * from employee
where salary > any(select salary from employee where dept_id = 'd2');

-- return thr employee details those salary is greater than ant one of sales dept employees salary(except sales(d2) dept

-- return the sale (d2) dept employee data
select * from employee
where dept_id = 'd2';

select * from employee
where id in (select id from employee where dept_id = 'd2');

-- return the employee details those salary is greater than all of sales
select * from employee
where salary > all(select salary from employee where dept_id = 'd2');

-- use classismodels
use classicmodels;
select * from customers;

select * from orders;
-- return the customer details who places order
select * from customers
where customernumber in (select customernumber from orders);

select * from customers
where exists(select 1 from orders where orders.customernumber = customers.customernumber);

select * from orderdetails;
-- return the customer details those who are placed order product code = 'S10_1678'
select * from customers
where customernumber in (select customernumber from orders
                        where ordernumber in (select ordernumber from orderdetails
											  where productcode = 'S10_1678'));