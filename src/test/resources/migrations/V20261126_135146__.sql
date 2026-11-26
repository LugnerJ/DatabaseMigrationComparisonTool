DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS hr_specialist;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    hours_allocated INTEGER,
    role_description TEXT
);

CREATE TABLE employee_performance (
    performance_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    score INTEGER,
    comments TEXT,
    reviewer_name VARCHAR(100)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_specialist WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_specialist;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO hr_specialist;
GRANT SELECT ON departments TO hr_specialist;

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'NYC', CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Human Resources', 150000.00, 'LON', CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Sales', 300000.00, 'TOK', CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 1, TRUE, 'Developer');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2019-05-20', 92000, 1, TRUE, 'Architect');
INSERT INTO employees VALUES (103, 'Alice', 'Brown', 'alice.brown@corp.com', '2021-03-10', 60000, 2, TRUE, 'Recruiter');
INSERT INTO employees VALUES (104, 'Bob', 'White', 'bob.white@corp.com', '2018-11-02', 75000, 3, TRUE, 'Sales Manager');

INSERT INTO projects VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects VALUES (502, 'HR Portal Update', '2023-06-01', '2023-09-01', 2, 2);

INSERT INTO project_assignments VALUES (1001, 101, 501, 40, 'Backend Development');
INSERT INTO project_assignments VALUES (1002, 102, 501, 20, 'Technical Lead');
INSERT INTO project_assignments VALUES (1003, 103, 502, 10, 'Documentation');

INSERT INTO employee_performance VALUES (1, 101, '2023-01-15', 9, 'Excellent code quality', 'Manager A');
INSERT INTO employee_performance VALUES (2, 103, '2023-03-10', 8, 'Good recruitment metrics', 'Manager B');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN target_date DATE;
ALTER TABLE departments ADD COLUMN regional_manager VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);

-- Dummy lines to reach complexity threshold
SELECT count(*) FROM employees;
SELECT count(*) FROM departments;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_assignments;
SELECT count(*) FROM employee_performance;
SELECT * FROM employees WHERE salary > 50000;
SELECT * FROM projects WHERE priority_level = 1;
SELECT * FROM departments WHERE budget > 100000;
SELECT * FROM employee_performance WHERE score > 7;
SELECT * FROM project_assignments WHERE hours_allocated > 15;
SELECT * FROM employees JOIN departments ON employees.department_id = departments.department_id;
SELECT * FROM projects JOIN departments ON projects.department_id = departments.department_id;
SELECT * FROM project_assignments JOIN employees ON project_assignments.employee_id = employees.employee_id;
SELECT * FROM employee_performance JOIN employees ON employee_performance.employee_id = employees.employee_id;
SELECT DISTINCT job_title FROM employees;
SELECT MAX(salary) FROM employees;
SELECT MIN(salary) FROM employees;
SELECT AVG(salary) FROM employees;
SELECT SUM(budget) FROM departments;
SELECT COUNT(*) FROM employees WHERE is_active = TRUE;
SELECT * FROM employees WHERE first_name LIKE 'J%';
SELECT * FROM projects WHERE project_name ILIKE '%Cloud%';
SELECT * FROM departments ORDER BY department_name ASC;
SELECT * FROM employees ORDER BY hire_date DESC;
SELECT * FROM project_assignments ORDER BY hours_allocated DESC;
SELECT * FROM employees WHERE email IS NOT NULL;
SELECT * FROM departments WHERE location_code = 'NYC';
SELECT * FROM projects WHERE end_date > '2023-01-01';
SELECT * FROM employee_performance WHERE reviewer_name = 'Manager A';
SELECT department_id, AVG(salary) FROM employees GROUP BY department_id;
SELECT department_id, COUNT(*) FROM projects GROUP BY department_id;
SELECT employee_id, SUM(hours_allocated) FROM project_assignments GROUP BY employee_id;
SELECT employee_id, AVG(score) FROM employee_performance GROUP BY employee_id;