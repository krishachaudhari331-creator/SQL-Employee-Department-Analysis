SELECT
    employee_name,
    salary,
    COALESCE(department_name, 'Not Assigned') AS department,
    location
FROM employees
LEFT JOIN departments
ON employees.department_id = departments.department_id;


SELECT
    departments.department_name,
    COUNT(employees.employee_id) AS total_employees,
    AVG(employees.salary) AS average_salary
FROM employees
INNER JOIN departments
ON employees.department_id = departments.department_id
GROUP BY departments.department_name;


SELECT employee_name, salary
FROM employees
WHERE salary = (
    SELECT MAX(salary)
    FROM employees
);


SELECT
    departments.department_name,
    AVG(employees.salary) AS average_salary,
    COUNT(employees.employee_id) AS total_employees
FROM employees
INNER JOIN departments
ON employees.department_id = departments.department_id
GROUP BY departments.department_name
HAVING AVG(employees.salary) > 45000;


SELECT
    employee_name,
    salary,
    DENSE_RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM employees;


SELECT employee_name, salary
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);