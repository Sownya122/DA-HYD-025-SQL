use it;
select * from employee;

-- find maximum salary in each dept
select dept_id, max(salary) from employee
group by dept_id;
-- find maximum salary employee details in each dept
select * from employee e1
where e1.salary = (max salary of e1. employee dept);

select * from employee e1
where e1.salary = (select max(salary) from employee e2
                   where e1.dept_id = e2.dept_id);

-- return the minimum salary employee details in each dept
select * from employee e1
where e1.salary = (select min(salary) from employee e2
				where e1.dept_id = e2.dept_id);

-- return the employee details those salary is morethan their dept avg salary
select * from employee e1
where e1.salary > (select avg(salary) from employee e2
				where e1.dept_id = e2.dept_id);
                