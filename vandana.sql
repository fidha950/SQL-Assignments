use employees;

create table Customersss(customer_id INT,Customer_name varchar(20));
    insert into customersss values(1,"ARUN"),
								 (2,"SNEHA"),
                                 (3,"RAGAV");
		SELECT*FROM Customersss;
        
create table Orderss(order_id int,customer_id int);
        insert into orderss values(101,1),
                            (102,1),
                            (103,3);
                            select*from orderss;
                            
                            
select customer_name from customersss c 
                       where exists ( 
                       select 1
                       from orderss o 
                       where o.customer_id = c.customer_id);
                       
                       
select customer_name from customersss c 
                       where not exists ( 
                       select 1
                       from orderss o 
                       where o.customer_id = c.customer_id);
                       
                       
                       
                       
create table EMPLOYEE (emp_id int,name varchar(30),Department varchar(50),Salary int);
insert into EMPLOYEE values(1,"Anu","HR",30000),
					   (2,"Manu","HR",40000),
                       (3,"Arun","IT",50000),
                       (4,"Meera","IT",60000),
                       (5,"Rahul","IT",45000);
SELECT*FROM EMPLOYEE;


select 
    name,
    department,
    salary, 
   rank () over( partition by department
    order by salary desc ) as salary_rank from employee;
    
    
    
    select 
    name,
    department,
    salary, 
    row_number () over(
    order by salary desc ) as row_no from employee;
    
    
    create table employe(name varchar(50), salary int);

insert into employe values('meera',60000),
							('arun',50000),
                            ('Rahul',50000),
                            ('manu',40000),
                            ('anu',30000);
                            select*from employe ;

select 
    name,
    salary, 
   rank () over( 
    order by salary desc ) as salary_rank from employe;
                            
 
-- dense ranke

select 
    name,
salary, 
   dense_rank () over( 
    order by salary desc ) as salary_rank from employe;
    
    
    -- ntile 
    select 
    name,
salary, 
ntile(3) over( 
    order by salary desc ) as salary_group from employe;
    
    -- based on value function
    
    CREATE TABLE SALES(MONTH VARCHAR(50),SALES INT);
INSERT INTO SALES VALUES('JANUARY',10000),
                        ('FEBRUARY',15000),
                        ('MARCH',12000),
                        ('APRIL',18000);
SELECT * FROM SALES ;

SELECT
    Month,
    Sales,
    LAG(Sales) OVER (
        ORDER BY Month
    ) AS Previous_Sales
FROM Sales;


-- lead
SELECT
    Month,
    Sales,
    lead(Sales,2) OVER (
        ORDER BY Month
    ) AS next_Sales
FROM Sales;

--- first values



CREATE TABLE EMPLOYEEE(NAME VARCHAR(50),SALARY INT);
INSERT INTO EMPLOYEEE VALUES('ANU',30000),
							('MANU',40000),
                            ('ARUN',50000);
						
SELECT*FROM EMPLOYEEE;
-- count 
select name,
department,
count(*) over(partition by department ) as emploee_count
from employee;


--- min 
select name,
department,
min(salary) over(partition by department ) as min_salary
from employee;


-- max
select name,
department,
salary,
max(salary) over(partition by department ) as max_salary
from employee;
    
    
    
    
    
    
    
    
    