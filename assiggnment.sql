create database feb3
use feb3
create table orders
(
orderid int,
orderdate date,
amount int,
customerid int
)
select * from orders

insert into orders values
(101,'2024-01-01',500,1),
(102,'2024-05-02',1500,3),
(103,'2024-02-06',700,2),
(104,'2024-06-08',100,9),
(105,'2024-07-12',120,8)
create table customer
(
customerid int,
firstname varchar(50),
lastname varchar(50),
email varchar(30),
address varchar(50),
city varchar(20),
state varchar(20),
zip char(6)
)

insert into customer values
(1,'abhishek','singh','as@gmail.com','MGRoad','Mumbai','Maharastra','430003'),
(2,'ishika','k','ik@outlook.com','VVPuram','Bang','Karnataka','456781'),
(3,'chirag','dhamija','cd@gmail.com','LKPuram','HYD','TS','56001'),
(4,'vivek','gupta','vk@gmail.com','Raj Nagar','Delhi','Delhi','234561'),
(5,'ganesh','ram','gr@gmail.com','Lalnagar','Sanjose','USA','987654')
select *from customer
--1. Use the inbuilt functions and find the minimum, maximum and average
--amount from the orders table

select max(amount)as from orders
select min(amount) from orders
--2. Create a user-defined function which will multiply the given number with 10
create function multiple_of_10
(
@a int
)
returns int
as begin
return @a * 10
end 
select dbo.multiple_of_10 as result


select 
case when 100<200 then '100 is less than 200'
when 100>200 then '100 is greater than 200'
else 'equal to 200'
end as result
select 
case 
when 1000<2000 then '1000 is less then 2000'
when 2000>3000 then '3000is greater then 20000'
end as result
--4. Using a case statement, find the status of the amount. Set the status of the
--amount as high amount, low amount or medium amount based upon the
--condition. 
select*
 case
when amount < 600 then 'high'
when amount > 300 then 'medium'
else low_amount
end as  no_amunt
from orders
--5. Create a user-defined function, to fetch the amount greater than then given
--input.
create function amount(
@a int
)
returns int
as begin 
return @a*10
end
select dbo.amount as result

create function amountgt(@a int)
returns table
as
return(select * from orders where amount>@a)

select * from amountgt(100)
---asiggiment-2 ---
--1. Arrange the ‘Orders’ dataset in decreasing order of amount
select *from orders order by amount desc

--2. Create a table with the name ‘Employee_details1’ consisting of these
--columns: ‘Emp_id’, ‘Emp_name’, ‘Emp_salary’. Create another table with
--the name ‘Employee_details2’ consisting of the same columns as the first
--table. 
create table Employee_details1
(
emp_id int,
emp_name varchar(50),
emp_salary int
)
create table Employee_details2
(
emp_id int,
emp_name varchar(50),
emp_salary int
)
insert into Employee_details1 values
(1,'A',3000),
(2,'B',2500),
(3,'c',4000),
(4,'D',3500),
(5,'E',3000)

insert into Employee_details2 values
(1,'A',3000),
(2,'B',2500),
(3,'c',4000),
(6,'F',3500),
(7,'G',3000)
select *from Employee_details2
select*from Employee_details1
--3. Apply the UNION operator on these two tables
select *from Employee_details2
union
select*from Employee_details1

--4. Apply the INTERSECT operator on these two tables

select *from Employee_details2
intersect
select*from Employee_details1
--5. Apply the EXCEPT operator on these two tables
select *from Employee_details2
except
select*from Employee_details1