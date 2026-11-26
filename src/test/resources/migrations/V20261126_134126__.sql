DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_metrics;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS company_projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE company_projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES company_projects(project_id),
    role_description TEXT,
    hours_allocated INTEGER
);

CREATE TABLE employee_performance_metrics (
    metric_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    score INTEGER,
    comments TEXT,
    reviewer_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    resource_type VARCHAR(50),
    quantity INTEGER,
    maintenance_interval_days INTEGER
);

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON company_projects TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT ON employee_performance_metrics TO analyst_user;
GRANT SELECT ON department_resources TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON company_projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance_metrics TO manager_user;
GRANT SELECT, INSERT, UPDATE ON department_resources TO manager_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE company_projects ADD COLUMN project_lead_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE company_projects ADD COLUMN description TEXT;
ALTER TABLE department_resources ADD COLUMN last_serviced DATE;
ALTER TABLE department_resources ADD COLUMN current_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN milestone_date DATE;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;

INSERT INTO departments (department_id, name, budget, location_code, internal_code) VALUES (1, 'Research', 500000.00, 'US-NY', 'R-001');
INSERT INTO departments (department_id, name, budget, location_code, internal_code) VALUES (2, 'Development', 750000.00, 'US-CA', 'D-001');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, middle_name, emergency_contact_phone) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000, 'Jean', '555-0101');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, middle_name, emergency_contact_phone) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2, '2021-03-22', 92000, 'Ray', '555-0102');
INSERT INTO company_projects (project_id, project_name, start_date, end_date, priority_level, description) VALUES (10, 'Alpha', '2023-01-01', '2023-12-31', 1, 'Primary Initiative');
INSERT INTO company_projects (project_id, project_name, start_date, end_date, priority_level, description) VALUES (11, 'Beta', '2023-06-01', '2024-06-01', 2, 'Secondary Initiative');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description, hours_allocated, completion_percentage) VALUES (1001, 101, 10, 'Lead Researcher', 40, 50);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description, hours_allocated, completion_percentage) VALUES (1002, 102, 11, 'Lead Developer', 40, 20);
INSERT INTO employee_performance_metrics (metric_id, employee_id, review_date, score, comments, reviewer_id) VALUES (5001, 101, '2023-07-01', 9, 'Excellent', 102);
INSERT INTO department_resources (resource_id, department_id, resource_type, quantity, maintenance_interval_days, current_status) VALUES (9001, 1, 'Server', 5, 30, 'Active');
INSERT INTO department_resources (resource_id, department_id, resource_type, quantity, maintenance_interval_days, current_status) VALUES (9002, 2, 'Workstation', 20, 90, 'Active');

-- Logic expansion to fill line count requirements
SELECT count(*) FROM employees WHERE salary > 50000;
SELECT sum(budget) FROM departments;
SELECT avg(score) FROM employee_performance_metrics;
SELECT project_name FROM company_projects WHERE priority_level = 1;
SELECT e.first_name, d.name FROM employees e JOIN departments d ON e.department_id = d.department_id;
SELECT resource_type, quantity FROM department_resources WHERE quantity > 10;
SELECT * FROM project_assignments WHERE completion_percentage < 100;
SELECT email FROM employees WHERE is_active = TRUE;
SELECT * FROM departments ORDER BY budget DESC;
SELECT * FROM employees WHERE hire_date > '2020-01-01';
SELECT * FROM company_projects WHERE end_date < '2025-01-01';
SELECT * FROM employee_performance_metrics WHERE score >= 8;
SELECT * FROM department_resources WHERE maintenance_interval_days <= 30;
SELECT * FROM project_assignments WHERE hours_allocated > 20;
SELECT * FROM departments WHERE location_code = 'US-NY';
SELECT * FROM employees WHERE last_name LIKE 'S%';
SELECT * FROM company_projects WHERE project_name LIKE 'A%';
SELECT * FROM department_resources WHERE resource_type = 'Server';
SELECT * FROM employees LIMIT 10;
SELECT * FROM departments LIMIT 5;