Create Database SubQueries_Assignment;
Use SubQueries_Assignment;

Create table Employee(
emp_id int primary key,
name Varchar(50),
department_id Varchar(50),
salary int
);

Create table Department(
department_id varchar (20) primary key,
department_name Varchar(50),
location Varchar(50)
);

Create table Sales(
sale_id int primary key,
emp_id int,
sale_amount int,
sale_date date
);


Insert into Employee
values 
(101,'Abhishek','D01',62000),
(102,'Shubham','D01',58000),
(103,'Priya','D02',67000),
(104,'Rohit','D02',64000),
(105,'Neha','D03',72000),
(106,'Aman','D03',55000),
(107,'Ravi','D04',60000),
(108,'Sneha','D04',75000),
(109,'Kiran','D05',70000),
(110,'Tanuja','D05',65000);


Insert into Department
values 
('D01','Sales','Mumbai'),
('D02','Marketing','Delhi'),
('D03','Finance','Pune'),
('D04','HR',"Bengaluru"),
('D05','IT','Bengaluru');


Insert into Sales
values 
(201,101,4500,'2025-01-05'),
(202,102,7800,'2025-01-10'),
(203,103,6700,'2025-01-14'),
(204,104,12000,'2025-01-20'),
(205,105,9800,'2025-02-02'),
(206,106,10500,'2025-02-05'),
(207,107,3200,'2025-02-09'),
(208,108,5100,'2025-02-15'),
(209,109,3900,'2025-02-20'),
(210,110,7200,'2025-03-01');


Select * from department;
Select * from employee;
Select * from sales;

#Basic Level
#Q1.Retrieve the names of employees who earn more than the average salary of all employees.

Select * from employee
Where Salary > (Select avg(salary) from employee);
 
#Q2Find the employees who belong to the department with the highest average salary.

Select * from employee
Where department_id = (
	select department_id from employee
    group by department_id
    order by avg(salary) Desc
    limit 1);
    
# Q3 List all employees who have made at least one sale.

SELECT * FROM Employee
WHERE emp_id IN (SELECT DISTINCT emp_id FROM Sales);


#Q4.Find the employee with the highest sale amount.

Select name from employee
where emp_id = (Select emp_id from sales
order by sale_amount Desc
Limit 1 );

#Q5.Retrieve the names of employees whose salaries are higher than Shubham’s salary.

Select name from employee
where salary > (select salary from employee where name ='shubham');

#Intermediate Level
#Q1. Find employees who work in the same department as Abhishek.

Select name from employee
where department_id =(select department_id from employee where name = 'Abhishek');

#Q2.List departments that have at least one employee earning more than ₹60,000.

SELECT department_name 
FROM Department
WHERE department_id IN (
    SELECT DISTINCT department_id 
    FROM Employee 
    WHERE salary > 60000);

#3.Find the department name of the employee who made the highest sale.

Select d.department_name from department d
where department_id =( Select department_id from employee
where emp_id =(select emp_id from sales 
order by sale_amount desc
limit 1));


#Q4.Retrieve employees who have made sales greater than the average sale amount.

select * from employee
where emp_id in (select emp_id from sales
where Sale_amount >
(select avg(sale_amount) from sales)
);

#Q5 Find the total sales made by employees who earn more than the average salary.

Select emp_id,sum(sale_amount) as total_sales from sales
where emp_id in (select emp_id from employee
where salary > (select avg(salary) from employee)) 
group by emp_id
order by total_sales Desc;


#Advanced Level
#Q1.Find employees who have not made any sales.

Select name from employee
Where emp_id not in (select distinct emp_id from sales);

#Q2.List departments where the average salary is above ₹55,000.

Select department_name from department
where department_id in ( select department_id from employee
group by department_id
having avg(salary) > 55000);


#Q3 Retrieve department names where the total sales exceed ₹10,000.

Select department_name from department
where department_id in (select department_id from employee
where emp_id  in (select emp_id from sales
group by emp_id
having sum(sale_amount) > 10000));


#Q4 Find the employee who has made the second-highest sale.

select name from employee 
where emp_id in (select emp_id from sales
where sale_amount = (select max(sale_amount) from sales
where sale_amount < (select max(sale_amount) from sales)
 ));
 
 #Q5 Retrieve the names of employees whose salary is greater than the highest sale amount recorded.
 
Select name from employee
where salary > (select max(sale_amount) from sales);


 

