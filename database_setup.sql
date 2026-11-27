
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department_id INT,
    salary INT
);


CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50),
    location VARCHAR(50)
);

INSERT INTO employees
(employee_id, employee_name, department_id, salary)
VALUES
(1, 'Aarav', 101, 45000),
(2, 'Riya', 102, 50000),
(3, 'Kabir', 103, 40000),
(4, 'Anaya', 101, 55000),
(5, 'Vivaan', 104, 35000),
(6, 'Meera', 102, 60000);

INSERT INTO departments
(department_id, department_name, location)
VALUES
(101, 'IT', 'Ahmedabad'),
(102, 'HR', 'Mumbai'),
(103, 'Finance', 'Delhi'),
(105, 'Marketing', 'Pune');