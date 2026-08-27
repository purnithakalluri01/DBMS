-- SQL QUERIES TEST 3
-- Employee and Department Tables
-- MySQL

CREATE DATABASE IF NOT EXISTS EmployeeDB;
USE EmployeeDB;

-- Remove old tables so the script can be executed again safely
DROP TABLE IF EXISTS Employee;
DROP TABLE IF EXISTS Department;

-- Create Department table
CREATE TABLE Department (
    DeptId VARCHAR(2) PRIMARY KEY,
    Dname VARCHAR(20) NOT NULL
);

-- Insert Department records
INSERT INTO Department (DeptId, Dname) VALUES
('D1', 'Sales'),
('D2', 'Marketing'),
('D3', 'Finance');

-- Create Employee table
CREATE TABLE Employee (
    Eid INT PRIMARY KEY,
    Ename VARCHAR(20),
    DeptId VARCHAR(2),
    Designation VARCHAR(20),
    Salary INT CHECK (Salary >= 10000),
    DOJ DATE,
    FOREIGN KEY (DeptId) REFERENCES Department(DeptId)
);

-- Insert Employee records
INSERT INTO Employee (Eid, Ename, DeptId, Designation, Salary, DOJ) VALUES
(101, 'Sudha', 'D2', 'Clerk', 20000, '2010-04-01'),
(102, 'David', 'D1', 'Manager', 50000, '2018-02-18'),
(103, 'Preethi', 'D3', 'Clerk', 35000, '2011-06-13'),
(104, 'Kiran', 'D1', 'Salesman', 20000, '2014-03-07'),
(105, 'Meenal', 'D2', 'Clerk', 50000, '2011-12-09'),
(106, 'Sunitha', 'D3', 'Manager', 60000, '2018-09-25'),
(107, 'Akhil', 'D3', 'Clerk', 25000, '2016-02-14'),
(108, 'Sushma', 'D2', 'Manager', 45000, '2012-01-31');

-- Q1. Display employees who earn more than the average salary.
SELECT *
FROM Employee
WHERE Salary > (SELECT AVG(Salary) FROM Employee);

-- Q2. Display Eid, Ename and Dname.
SELECT E.Eid, E.Ename, D.Dname
FROM Employee E
JOIN Department D
ON E.DeptId = D.DeptId
ORDER BY E.Eid;

-- Q3. Sort employees in descending order of salary.
SELECT *
FROM Employee
ORDER BY Salary DESC;

-- Q4. Display all job designations without repetitions.
SELECT DISTINCT Designation
FROM Employee;

-- Q5. Display employee details department-wise and in ascending order of salary.
SELECT *
FROM Employee
ORDER BY DeptId, Salary ASC;

-- Q6. Display all clerks in Department D2.
SELECT *
FROM Employee
WHERE Designation = 'Clerk'
AND DeptId = 'D2';

-- Q7. Display all employees who joined in the year 2011.
SELECT *
FROM Employee
WHERE YEAR(DOJ) = 2011;

-- Q8. Display all employees who joined in the month of February.
SELECT *
FROM Employee
WHERE MONTH(DOJ) = 2;

-- Q9. Display employees whose salary is between 30000 and 45000.
SELECT *
FROM Employee
WHERE Salary BETWEEN 30000 AND 45000;

-- Q10. Display employee details with work experience till the current date.
SELECT *,
       TIMESTAMPDIFF(YEAR, DOJ, CURDATE()) AS Work_Experience
FROM Employee;
