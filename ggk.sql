use employees;
CREATE TABLE Employees (EmployeeID INT,
    EmployeeName VARCHAR(50),
    Department VARCHAR(30),
    JobRole VARCHAR(30),
    MonthlySalary DECIMAL(10,2),
    JoiningYear INT);
    
    drop table employees;
INSERT INTO Employees
(EmployeeID, EmployeeName, Department, JobRole, MonthlySalary, JoiningYear)
VALUES
(1, 'Anu', 'HR', 'HR Executive', 25000, 2022),
(2, 'Rahul', 'IT', 'Software Developer', 45000, 2021),
(3, 'Fathima', 'Finance', 'Accountant', 35000, 2023),
(4, 'Arjun', 'IT', 'Data Analyst', 40000, 2022),
(5, 'Meera', 'Marketing', 'Marketing Executive', 30000, 2024),
(6, 'Vishnu', 'Sales', 'Sales Executive', 28000, 2021),
(7, 'Sneha', 'HR', 'Recruiter', 32000, 2023),
(8, 'Akhil', 'IT', 'Senior Developer', 60000, 2020),
(9, 'Diya', 'Finance', 'Financial Analyst', 42000, 2022),
(10, 'Nikhil', 'Sales', 'Sales Manager', 55000, 2019);

select * from employees;

DELIMITER //

CREATE FUNCTION GetAnnualSalary(monthly_salary DECIMAL(10,2))
RETURNS DECIMAL(12,2)
DETERMINISTIC
BEGIN
    RETURN monthly_salary * 12;
END //

DELIMITER ;

SELECT
    EmployeeID,
    EmployeeName,
    Department,
    MonthlySalary,
    GetAnnualSalary(MonthlySalary) AS AnnualSalary
FROM Employees;

SELECT EmployeeName, MonthlySalary * 12 AS AnnualSalary
FROM Employees;

SELECT EmployeeName, GetAnnualSalary(MonthlySalary) AS AnnualSalary
FROM Employees;

