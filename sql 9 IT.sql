create database IT;
use IT;
create table Department(
d_id varchar(20), 
d_Name varchar(20),
location varchar(20));

create table Employee(
ID varchar(20),
name varchar(20),
Dept_id varchar(20),
salary int);

insert into Department (d_id,d_Name,location)
 values
 ("D1","IT","AP"),
 ("D2","Sales","TG"),
 ("D3","HR","UP");
 
 insert into Employee (id,name,Dept_id,salary)
 values
 ("E1","A","D1",30),
 ("E2","B","D1",35),
 ("E3","C","D2",25),
 ("E5","D","D2",29),
 ("E6","E",Null,31);
 select* from Employee;
 select* from Department;
 
 -- return the employee datails with dept name who belongs to atleast one table
 select id,name,d_name from employee 
 inner join Department
 on employee.dept_id = Department.d_id;
 
  -- return the employee datails with dept name who belongs to atleast one table, where salry >30
  select id,name,d_name from employee 
 inner join Department
 on employee.dept_id = Department.d_id
 where salary >30;
 
 -- return count of  every employee in department
 
 select d_name,count(*) from employee
 inner join Department
 on employee.dept_id = Department.d_id
 group by d_name;
 
 -- return employee details with dept name who belongs to some dept using equie join
 select id, name, d_name from employee, Department
 where employee.dept_id = Department.d_id;
 
  -- return employee details with dept name who belongs to some dept using natural join
 select id, name, d_name,salary from employee
natural join Department; 

-- rename d_id as dept_id
alter table department rename column d_id to dept_id;

-- left join
select id,name, d_name,location from employee 
left join Department
on employee.dept_id = Department.dept_id;

-- select the AP location employees details

-- using inner join
select id,name, department.Dept_id, d_name,location from employee
inner join Department
on employee.dept_id = Department.dept_id
where location = 'AP';

-- using right join
select id,name, department.Dept_id, d_name,location from Department
right join employee
on employee.dept_id = Department.dept_id
where location = 'AP';

-- return each dept employee details
select id,name, department.Dept_id, d_name,location,salary from Department
left join employee
on employee.dept_id = Department.dept_id;


-- full join
(select id,name, department.Dept_id, d_name,location,salary from Department
left join employee
on employee.dept_id = Department.dept_id)
union all
(select id,name, department.Dept_id, d_name,location,salary from Department
right join employee
on employee.dept_id = Department.dept_id);