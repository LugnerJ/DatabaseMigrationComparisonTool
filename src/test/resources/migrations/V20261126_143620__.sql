DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    deadline DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    role_type VARCHAR(50)
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

GRANT ALL PRIVILEGES ON departments TO manager_role;
GRANT ALL PRIVILEGES ON employees TO manager_role;
GRANT ALL PRIVILEGES ON projects TO manager_role;
GRANT ALL PRIVILEGES ON project_tasks TO manager_role;
GRANT ALL PRIVILEGES ON project_assignments TO manager_role;

GRANT manager_role TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 5000000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 2000000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Chicago', 1000000);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000, '2020-01-15');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 85000, '2021-03-22');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, 75000, '2022-06-10');

INSERT INTO projects (project_id, project_name, deadline, priority, manager_id) VALUES (5001, 'Cloud Migration', '2025-12-31', 1, 101);
INSERT INTO projects (project_id, project_name, deadline, priority, manager_id) VALUES (5002, 'Brand Refresh', '2024-06-30', 2, 103);

INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (9001, 5001, 'Setup Database Cluster', 40, 'Pending');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (9002, 5001, 'Refactor API Endpoints', 80, 'InProgress');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (9003, 5002, 'Design Logo Concepts', 20, 'Completed');

INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_type) VALUES (1, 101, 9001, 'Lead');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_type) VALUES (2, 102, 9002, 'Developer');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_type) VALUES (3, 103, 9003, 'Designer');

ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_worked INTEGER DEFAULT 0;

UPDATE departments SET budget = budget * 1.1 WHERE dept_id = 1;
UPDATE employees SET salary = salary + 5000 WHERE dept_id = 1;
UPDATE projects SET budget_estimate = 150000.00 WHERE project_id = 5001;
UPDATE project_tasks SET priority_level = 1 WHERE task_id = 9001;
UPDATE project_tasks SET priority_level = 2 WHERE task_id = 9002;
UPDATE project_tasks SET priority_level = 3 WHERE task_id = 9003;
UPDATE project_assignments SET hours_worked = 10 WHERE assignment_id = 1;

ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN emp_id SET NOT NULL;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Austin', 3000000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (104, 'David', 'Wilson', 'david@company.com', 4, 90000, '2023-01-05');
INSERT INTO projects (project_id, project_name, deadline, priority, manager_id) VALUES (5003, 'New Sales Strategy', '2024-12-01', 1, 104);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (9004, 5003, 'Market Research', 60, 'Pending');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_type) VALUES (4, 104, 9004, 'Manager');

UPDATE departments SET location = 'Dallas' WHERE dept_id = 4;
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 104;

ALTER TABLE departments ALTER COLUMN active SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_assignments ALTER COLUMN hours_worked SET DEFAULT 0;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'R&D', 'Boston', 8000000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (105, 'Eve', 'Miller', 'eve@company.com', 5, 120000, '2023-05-20');
INSERT INTO projects (project_id, project_name, deadline, priority, manager_id) VALUES (5004, 'AI Prototype', '2026-06-01', 1, 105);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (9005, 5004, 'Training Models', 200, 'Pending');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_type) VALUES (5, 105, 9005, 'Architect');

UPDATE departments SET budget = 8500000 WHERE dept_id = 5;
UPDATE projects SET priority = 1 WHERE project_id = 5004;
UPDATE project_tasks SET priority_level = 1 WHERE task_id = 9005;
UPDATE project_assignments SET hours_worked = 50 WHERE assignment_id = 5;

ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN completion_date DATE;
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE DEFAULT CURRENT_DATE;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (6, 'Legal', 'London', 1500000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (106, 'Frank', 'Wright', 'frank@company.com', 6, 110000, '2023-08-15');
INSERT INTO projects (project_id, project_name, deadline, priority, manager_id) VALUES (5005, 'Compliance Audit', '2024-09-01', 2, 106);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (9006, 5005, 'Review Contracts', 30, 'Pending');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_type) VALUES (6, 106, 9006, 'Legal Counsel');

UPDATE projects SET is_active = TRUE WHERE project_id = 5005;
UPDATE project_tasks SET completion_date = '2024-08-30' WHERE task_id = 9003;
UPDATE project_assignments SET assigned_date = '2023-08-16' WHERE assignment_id = 6;

ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(15, 2);
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(255)