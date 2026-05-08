CREATE DATABASE CompanyDB;
USE CompanyDB;

CREATE TABLE department (
	dept_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    dept_name VARCHAR(255) NOT NULL,
    dept_location VARCHAR(255)
);

CREATE TABLE employee (
	emp_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    emp_name VARCHAR(100) NOT NULL,
    emp_gender INT DEFAULT 1,
    birth_date DATE,
    emp_salary DECIMAL (15,2),
    dept_id INT,
    CONSTRAINT FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);

CREATE TABLE project (
	project_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    emp_id INT,
    CONSTRAINT FOREIGN KEY (emp_id) REFERENCES employee(emp_id)
);

ALTER TABLE employee
ADD COLUMN email VARCHAR(100) UNIQUE;

ALTER TABLE project
MODIFY COLUMN project_name VARCHAR(200);

INSERT INTO department 
VALUE (DEFAULT, 'IT', 'Ha Noi'),
(DEFAULT, 'HR', 'HCM'),
(DEFAULT, 'Marketing', 'Da Nang');

INSERT INTO employee 
VALUE (DEFAULT, 'Nguyen Van A', '1', '1990-01-15', '1500', '1', 'a@gmail.com'),
	(DEFAULT, 'Tran Thi B', '0', '1990-05-20', '1200', '1', 'b@gmail.com'),
    (DEFAULT, 'Le Minh C', '1', '1988-10-10', '2000', '2', 'c@gmail.com'),
    (DEFAULT, 'Pham Thi D', '0', '1992-12-05', '1800', '3', 'd@gmail.com');
    
INSERT INTO project 
VALUE (DEFAULT, 'Website Redesign', '1', '2024-01-01', '2024-06-01'),
(DEFAULT, 'Recruitment System', '3', '2024-02-01', '2024-08-01'),
(DEFAULT, 'Marketing Campaign', '4', '2024-03-01', NULL);

SET SQL_SAFE_UPDATES = 0;

UPDATE employee
SET emp_salary = emp_salary + 200
WHERE dept_id = 1;

SELECT 
    emp_name,
    email,
    CASE 
        WHEN emp_gender = 1 THEN 'Nam'
        WHEN emp_gender = 0 THEN 'Nữ'
    END AS emp_gender
FROM employee;

SELECT 
    emp_name,
    emp_salary,
    dept_name
FROM employee 
INNER JOIN department 
ON dept_id = dept_id;

SELECT *
FROM employee
ORDER BY emp_salary DESC
LIMIT 2;

SELECT 
    dept_id,
    COUNT(*) AS total_employee
FROM employee
GROUP BY dept_id
HAVING COUNT(*) >= 2;

SELECT *
FROM employee
WHERE emp_salary > (
    SELECT AVG(emp_salary)
    FROM employee
);