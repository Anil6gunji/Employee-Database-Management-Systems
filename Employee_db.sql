CREATE DATABASE employee_db;
USE employee_db;
CREATE TABLE Departments(
			dept_id INT PRIMARY KEY,
            dept_name VARCHAR(50)
            );
CREATE TABLE Employees(
			emp_id INT PRIMARY KEY,
            emp_name VARCHAR(50),
            email VARCHAR(50),
            salary DECIMAL(10,2),
            dept_id INT,
            FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)            
            );
INSERT INTO Departments VALUES
(1,'IT'), (2,'HR'), (3,'Finance');

INSERT INTO Employees VALUES
(101,'Raj','raj@gmail.com',45000,1),
(102,'Anil','anil@gmail.com',50000,1),
(103,'Sneha','sneha@gmail.com',55000,2),
(104,'Kiran','kiran@gmail.com',60000,3);

SELECT * FROM Employees;
SELECT * FROM Departments;

DESC Employees;
DESC Departments;

-- 1. View all employees with department names 

SELECT e.emp_name,d.dept_name,e.salary
FROM Employees e
JOIN Departments d ON e.dept_id= d.dept_id;

-- 2. Find department-wise employee count

SELECT d.dept_name, COUNT(e.emp_id) AS emp_count
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_name
ORDER BY d.dept_name DESC;

-- 3. Find highest salary per department

SELECT  d.dept_name, MAX(e.salary) AS max_salary
FROM Employees e
JOIN Departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_name;

-- 4. Find employees earning above average salary

SELECT emp_name, salary
FROM Employees
WHERE salary > (SELECT AVG(salary) FROM Employees);

-- 5. Update salary department-wise
UPDATE Employees
SET salary = salary * 1.10
WHERE dept_id = 1;
