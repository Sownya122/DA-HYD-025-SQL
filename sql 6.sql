-- select classic models
use classicmodels;

select * from employees;
select * from orders;
select * from customers;
select * from productlines;

-- 1. find the each year total orders
select year(orderdate), count(*) as 'order in a year' from orders
group by year(orderdate);

-- 1.1 each month order in 2003
select month(orderdate), count(*) as total_count from orders
where year(orderDate) = 2003
group by month(orderDate)
order by total_count desc;

-- 2. get records whic comment is null
select * from orders
where comments is null;

-- 3. get records which comment is not null
select * from orders
where comments is not null;

-- 4. get the record which orders after 2004-05-01
select * from orders
where orderdate > '2004-05-01'; 

select * from customers;
select * from orders;

-- return customer id who placed at least on order
(select customernumber as CN from customers)
intersect
(select customernumber from orders);
-- return customer id who didn't placed at least on order
(select customernumber as CN from customers)
except
(select customernumber from orders);

show tables;

-- get the customers details who places order
select c.customernumber, c.customername from customers c
join orders o
on c.customernumber = o.customernumber;

-- return the customer details who didn't placed order
select c.customernumber, c.customername from customers c, orders o
where c.customernumber != o.customernumber and o.ordernumber is null;

select distinct c.customernumber, c.customername, o.ordernumber from customers c
left join orders o
on c.customernumber = o.customernumber
where ordernumber is null;

-- get each customer orders count in descending order
select distinct c.customernumber, c.customername, count(ordernumber) as total_count from customers c
left join orders o
on c.customernumber = o.customernumber
group by c.customernumber
order by total_count;

select * from orderdetails;

-- get the customer 



