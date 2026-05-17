
--CASE STUDY - 2
--SQL HANDSON SESSION
------------------------------------

------------------------------------



create database sql_128
use sql_128

-------------------------------------


CREATE TABLE LOCATION (
  Location_ID INT PRIMARY KEY,
  City VARCHAR(50)
);

INSERT INTO LOCATION (Location_ID, City)
VALUES (122, 'New York'),
       (123, 'Dallas'),
       (124, 'Chicago'),
       (167, 'Boston');


  CREATE TABLE DEPARTMENT (
  Department_Id INT PRIMARY KEY,
  Name VARCHAR(50),
  Location_Id INT,
  FOREIGN KEY (Location_Id) REFERENCES LOCATION(Location_ID)
);


INSERT INTO DEPARTMENT (Department_Id, Name, Location_Id)
VALUES (50, 'NON tech', 122),
       (20, 'Sales', 124),
       (30, 'Research', 123),
       (40, 'Operations', 167);



CREATE TABLE JOB
(JOB_ID INT PRIMARY KEY,
DESIGNATION VARCHAR(20))

INSERT  INTO JOB VALUES
(667, 'CLERK'),
(668,'STAFF'),
(669,'ANALYST'),
(670,'SALES_PERSON'),
(671,'MANAGER'),
(672, 'PRESIDENT')


CREATE TABLE EMPLOYEE
(EMPLOYEE_ID INT,
LAST_NAME VARCHAR(20),
FIRST_NAME VARCHAR(20),
MIDDLE_NAME CHAR(1),
JOB_ID INT FOREIGN KEY
REFERENCES JOB(JOB_ID),
MANAGER_ID INT,
HIRE_DATE DATE,
SALARY INT,
COMM INT,
DEPARTMENT_ID  INT FOREIGN KEY
REFERENCES DEPARTMENT(DEPARTMENT_ID))

INSERT INTO EMPLOYEE VALUES
(7362,'SMITH','JOHN','Q',667,7902,'17-DEC-84',800,NULL,20),
(7494,'ALLEN','KEVIN','J',670,7698,'20-FEB-84',1600,300,30),
(7505,'DOYLE','JEAN','K',671,7839,'04-APR-85',2850,NULl,30),
(7506,'DENNIS','LYNN','S',671,7839,'15-MAY-85',2750,NULL,30),
(7507,'BAKER','LESLIE','D',671,7839,'10-JUN-85',2200,NULL,40),
(7521,'WARK','CYNTHIA','D',670,7698,'22-FEB-85',1250,500,30)


select * from LOCATION
select * from JOB
select * from EMPLOYEE
select * from DEPARTMENT




--Create the following table:

--Simple Queries:
--1. List all the employee details.
--2. List all the department details.
--3. List all job details.
--4. List all the locations.

select * from LOCATION
select * from JOB
select * from EMPLOYEE
select * from DEPARTMENT

--5. List out the First Name, Last Name, Salary, Commission for all Employees.

select First_Name, Last_Name, Salary, Comm from EMPLOYEE


--6. List out the Employee ID, Last Name, Department ID for all employees and
--alias
--Employee ID as "ID of the Employee", Last Name as "Name of the
--Employee", Department ID as "Dep_id".

select EMPLOYEE_ID AS [ID of the Employee], LAST_NAME AS [Name of the
Employee], DEPARTMENT_ID AS [Dep_id] from EMPLOYEE


--7. List out the annual salary of the employees with their names only.

select FIRST_NAME + ' ' + MIDDLE_NAME + ' ' + LAST_NAME AS [NAME] ,
SALARY * 12 AS [annual salary] from EMPLOYEE




--WHERE Condition:
--1. List the details about "Smith".

select * from EMPLOYEE
where LAST_NAME = 'Smith'


--2. List out the employees who are working in department 20.

select * from EMPLOYEE
where  DEPARTMENT_ID = 20

--3. List out the employees who are earning salary between 2000 and 3000.

select * from EMPLOYEE
where SALARY BETWEEN 2000 and 3000 --is 2000 and 3000 included ? yes


--4. List out the employees who are working in department 10 or 20.

select * from EMPLOYEE

UPDATE EMPLOYEE
set DEPARTMENT_ID = 10
where COMM = 300

select * from EMPLOYEE
where DEPARTMENT_ID IN (10,20)

select * from EMPLOYEE
where DEPARTMENT_ID = 10 or DEPARTMENT_ID = 20

--5. Find out the employees who are not working in department 10 or 30

select * from EMPLOYEE
where DEPARTMENT_ID NOT IN(10,30) --correct method

select * from EMPLOYEE
where NOT DEPARTMENT_ID IN (10,30)


select * from EMPLOYEE
where DEPARTMENT_ID != 10 and DEPARTMENT_ID != 30

--6. List out the employees whose name starts with 'L'.

select * from EMPLOYEE
where FIRST_NAME LIKE 'L%' --l or L not Case sensitive


--7. List out the employees whose name starts with 'L' and ends with 'E'.


select * from EMPLOYEE
where FIRST_NAME LIKE 'L%E'

--8. List out the employees whose name length is 4 and start with 'J'.

select * from EMPLOYEE
where FIRST_NAME LIKE 'J%' and LEN(FIRST_NAME) = 4

select * from EMPLOYEE
where FIRST_NAME LIKE 'J___'


--9. List out the employees who are working in department 30 and draw the
--salaries more than 2500.

select * from EMPLOYEE
where DEPARTMENT_ID  = 30 and SALARY > 2500


--10. List out the employees who are not receiving commission.

select * from EMPLOYEE
where COMM IS NULL --empty

--ORDER BY Clause:

--1. List out the Employee ID and Last Name in ascending order based on the
--Employee ID.

select * from EMPLOYEE
order by EMPLOYEE_ID --default - asc

select EMPLOYEE_ID, LAST_NAME from EMPLOYEE
order by EMPLOYEE_ID asc

--2. List out the Employee ID and Name in descending order based on salary.


select concat( EMPLOYEE_ID, '-', LAST_NAME)  as details from EMPLOYEE
order by EMPLOYEE_ID desc


--3. List out the employee details according to their Last Name in ascending-order.

select * from EMPLOYEE
order by LAST_NAME asc


--4. List out the employee details according to their Last Name in ascending
--order and then Department ID in descending order.
select * from EMPLOYEE
order by LAST_NAME asc, DEPARTMENT_ID desc

select * from EMPLOYEE
order by DEPARTMENT_ID desc , LAST_NAME asc --first has high priority

--GROUP BY and HAVING Clause:

--1. List out the department wise maximum salary, minimum salary and
--average salary of the employees.

select DEPARTMENT_ID, max(SALARY) as maixmum, min(SALARY)as minimum, avg(SALARY) AS average from EMPLOYEE
group by DEPARTMENT_ID


--2. List out the job wise maximum salary, minimum salary and average
--salary of the employees.

select JOB_ID, max(SALARY) as maixmum, min(SALARY)as minimum, avg(SALARY) AS average from EMPLOYEE
group by JOB_ID


--3. List out the number of employees who joined each month in ascending order.

select MONTH(HIRE_DATE) as month, count(*) as [count of records] from EMPLOYEE
group by  MONTH(HIRE_DATE)
order by [count of records]

--4. List out the number of employees for each month and year in
--ascending order based on the year and month.

select YEAR(HIRE_DATE) as year_ ,MONTH(HIRE_DATE) as month, count(*) as [count of records] from EMPLOYEE
group by  YEAR(HIRE_DATE), MONTH(HIRE_DATE)
order by [count of records]


--5. List out the Department ID having at least four employees.

select DEPARTMENT_ID, count(*) as count_ from EMPLOYEE
group by DEPARTMENT_ID --categorize
having count(*) > =4

--6. How many employees joined in February month.

select datename(month,HIRE_DATE) as month_name
, month(Hire_Date) as month_number, 
count(*) as count_of_records
from EMPLOYEE
group by  datename(month,HIRE_DATE), month(Hire_Date) 
having month(Hire_Date) = 2

--7. How many employees joined in May or June month.


select 
count(*) as count_of_records, datename(month,Hire_date) as name_
from EMPLOYEE
where month(Hire_Date) IN (5,6) --filter
group by datename(month,Hire_date) --categorize  --correct


select 
count(*) as count_of_records, 
datename(month,Hire_date) as name_
from EMPLOYEE
group by datename(month,Hire_date)
having datename(month,Hire_date) IN ('JUNE','MAY') --use the same function


--8. How many employees joined in 1985?

select YEAR(Hire_Date) as year_, count(*) as count_of_records from EMPLOYEE
group by Year(Hire_Date) --categroize
having Year(Hire_date) =  1985

--9. How many employees joined each month in 1985?


select YEAR(Hire_Date) as year_,
month(Hire_Date) as month_,
datename(MONTH, hire_date) as name,
count(*) as count_of_records from EMPLOYEE
group by Year(Hire_Date), month(Hire_Date), datename(MONTH, hire_date) --categroize
having Year(Hire_date) =  1985

--10. How many employees were joined in April 1985?

select 
count(*) as count_of_records from EMPLOYEE
group by Year(Hire_Date), month(Hire_Date) --categroize
having Year(Hire_date) =  1985 and month(hire_date) = 4

--11. Which is the Department ID having greater than or equal to 3 employees
--joining in April 1985?

select Department_ID, count(*) as [count of records] from EMPLOYEE
group by Year(Hire_Date), month(Hire_Date), Department_ID --categroize
having Year(Hire_date) =  1985 and month(hire_date) = 4 and count(*) >= 3 --count is only 1





--day 2 casestudy 2




select * from LOCATION
select * from JOB
select * from EMPLOYEE
select * from DEPARTMENT






--Joins:
--1. List out employees with their department names.

select * from EMPLOYEE
select * from DEPARTMENT

select * from EMPLOYEE e
join --inner [default]
DEPARTMENT d
ON e.DEPARTMENT_ID = d.Department_Id

--2. Display employees with their designations.

select * from JOB
select * from EMPLOYEE


select * from JOB j
join --inner [default]
EMPLOYEE e
ON j.JOB_ID = e.JOB_ID

select concat(first_name, ' ',last_name) as NAME, DESIGNATION from JOB j
join --inner [default]
EMPLOYEE e
ON j.JOB_ID = e.JOB_ID


--3. Display the employees with their department names and city.

select * from EMPLOYEE
select * from DEPARTMENT
select * from LOCATION

select * from EMPLOYEE e--1 st table
join --inner [default]
DEPARTMENT d --2nd table
on e.DEPARTMENT_ID = d.Department_Id
join --inner [default]
LOCATION l --3rd table
on l.Location_ID = d.Location_Id



--4. How many employees are working in different departments? Display with
--department names.

select d.Name, count(*) as [count of employee] from EMPLOYEE e
join 
DEPARTMENT d
ON e.DEPARTMENT_ID = d.Department_Id
group by d.NAME

--5. How many employees are working in the sales department?

select d.Name, count(*) as [count of employee] from EMPLOYEE e
join 
DEPARTMENT d
ON e.DEPARTMENT_ID = d.Department_Id
group by d.NAME --categorizing
having d.Name = 'Sales' --filtering out

select d.Name, count(*) as [count of employee] from EMPLOYEE e
join 
DEPARTMENT d
ON e.DEPARTMENT_ID = d.Department_Id
where d.Name = 'Sales' --filtering out first
group by d.NAME --categorizing


--6. Which is the department having greater than or equal to 3
--employees and display the department names in
--ascending order.


select d.Name, count(*) as [count of employee] from EMPLOYEE e
join 
DEPARTMENT d
ON e.DEPARTMENT_ID = d.Department_Id
group by d.NAME --categorizing
having count(*) >=3
order by d.Name asc --default


--7. How many employees are working in 'Dallas'?

select l.City, count(*) as [count of employees] from EMPLOYEE e
join DEPARTMENT d
ON e.DEPARTMENT_ID = d.Department_Id
join LOCATION l
on l.Location_ID = d.Location_Id
group by l.City --categorized

select l.City, count(*) as [count of employees] from EMPLOYEE e
join DEPARTMENT d
ON e.DEPARTMENT_ID = d.Department_Id
join LOCATION l
on l.Location_ID = d.Location_Id
where l.City = 'Dallas'
group by l.City --categorized

select l.City, count(*) as [count of employees] from EMPLOYEE e
join DEPARTMENT d
ON e.DEPARTMENT_ID = d.Department_Id
join LOCATION l
on l.Location_ID = d.Location_Id
group by l.City --categorized
having l.City = 'Dallas'

--8. Display all employees in sales or operation departments.

select * from EMPLOYEE e
join DEPARTMENT d
ON e.DEPARTMENT_ID = d.Department_Id
where d.Name IN ('sales','operations')


--CONDITIONAL STATEMENT --CASE STATEMENTS

--1. Display the employee details with salary grades. Use conditional statement to
--create a grade column.

select FIRST_NAME, LAST_NAME , SALARY,
CASE
when SALARY >= 2500 then 'highest'
when SALARY >= 2000 then 'medium'
when SALARY >= 1000 then 'good'
else 'indefinite'
end as [grade column]
from EMPLOYEE

--2. List out the number of employees grade wise. Use conditional statement to
--create a grade column.

select SALARY,
CASE
when SALARY >= 2500 then 'highest'
when SALARY >= 2000 then 'medium'
when SALARY >= 1000 then 'good'
else 'indefinite'
end as [grade column]
from EMPLOYEE
group by SALARY,
	CASE
	when SALARY >= 2500 then 'highest'
	when SALARY >= 2000 then 'medium'
	when SALARY >= 1000 then 'good'
	else 'indefinite'
	end


select
CASE
when SALARY >= 2500 then 'highest'
when SALARY >= 2000 then 'medium'
when SALARY >= 1000 then 'good'
else 'indefinite'
end as [grade column],
count(*) as [count of employees]
from EMPLOYEE
group by  --categorized
	CASE
	when SALARY >= 2500 then 'highest'
	when SALARY >= 2000 then 'medium'
	when SALARY >= 1000 then 'good'
	else 'indefinite'
	end

--3. Display the employee salary grades and the number of employees between
--2000 to 5000 range of salary.


select
CASE
when SALARY >= 2500 then 'highest'
when SALARY >= 2000 then 'medium'
when SALARY >= 1000 then 'good'
else 'indefinite'
end as [grade column],
count(*) as [count of employees]
from EMPLOYEE
where SALARY between 2000 and 5000 --filtering
group by  --categorized
	CASE
	when SALARY >= 2500 then 'highest'
	when SALARY >= 2000 then 'medium'
	when SALARY >= 1000 then 'good'
	else 'indefinite'
	end

--Subqueries:
--1. Display the employees list who got the maximum salary.

select max(SALARY) from EMPLOYEE

select * from EMPLOYEE
where SALARY = (select max(SALARY) from EMPLOYEE)

--2. Display the employees who are working in the sales department.

--common departmentid

select DEPARTMENT_id from DEPARTMENT
where NAME = 'Sales'

select * from EMPLOYEE
where DEPARTMENT_ID IN (
select DEPARTMENT_id from DEPARTMENT
where NAME = 'Sales')

select * from EMPLOYEE
where DEPARTMENT_ID = (
select DEPARTMENT_id from DEPARTMENT
where NAME = 'Sales')

--3. Display the employees who are working as 'Clerk'.

select job_id from JOB
where DESIGNATION = 'clerk'


select * from EMPLOYEE
where JOB_ID IN (select job_id from JOB
where DESIGNATION = 'clerk')

--4. Display the list of employees who are living in 'Boston'.

select location_id from location
where city = 'BOston'

select department_id from DEPARTMENT
where location_id = (
select location_id from location
where city = 'BOston')

select * from EMPLOYEE
where DEPARTMENT_ID = (select department_id from DEPARTMENT
where location_id = (
select location_id from location
where city = 'BOston'))


--5. Find out the number of employees working in the sales department.

select department_id from DEPARTMENT
where Name = 'Sales'

select  count(*) as count_of_records from EMPLOYEE
where DEPARTMENT_ID = (select department_id from DEPARTMENT
where Name = 'Sales'
)

select department_id, count(*) as count_of_records from EMPLOYEE
where DEPARTMENT_ID = (select department_id from DEPARTMENT
where Name = 'Sales'
)
group by department_id

--6. Update the salaries of employees who are working as clerks on the basis of
--10%.

select Salary 
from EMPLOYEE
where job_id = (select job_id from job where DESIGNATION = 'clerk')

--100% --1
--110% --1.1

update Employee
set Salary = Salary * 1.1
where job_id = (select job_id from job where DESIGNATION = 'clerk')


--7. Display the second highest salary drawing employee details.

select max(Salary) from EMPLOYEE --firsthighest

select max(Salary) from EMPLOYEE
where Salary < (select max(Salary) from EMPLOYEE ) --second highest

select * from EMPLOYEE
where Salary = (select max(Salary) from EMPLOYEE
where Salary < (select max(Salary) from EMPLOYEE ) )

--8. List out the employees who earn more than every employee in department 30.

select max(Salary) from EMPLOYEE
where DEPARTMENT_ID = 30


select * from EMPLOYEE
where SALARY > (select max(Salary) from EMPLOYEE
where DEPARTMENT_ID = 30)


--9. Find out which department has no employees.

select distinct department_id from EMPLOYEE


select * from DEPARTMENT
where Department_Id NOT IN(
select distinct department_id from EMPLOYEE)


--10. Find out the employees who earn greater than the average salary for
--their department.

--correlated 

select * from EMployee e
where Salary > (
select avg(salary) from EMPLOYEE
where Department_id = e.DEPARTMENT_ID -- categorized 
)

select department_id, avg(Salary) from EMPLOYEE
group by DEPARTMENT_ID










