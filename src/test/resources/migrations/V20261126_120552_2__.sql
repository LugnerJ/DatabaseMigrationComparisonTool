DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    salary INTEGER,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT manager_role TO analyst_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'San Francisco', 150000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Chicago', 200000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Austin', 300000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Research', 'Boston', 450000.00);

INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id, status) VALUES ('John', 'Doe', 'jdoe@example.com', 85000, '2020-01-15', 1, 'Active');
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id, status) VALUES ('Jane', 'Smith', 'jsmith@example.com', 92000, '2019-05-22', 1, 'Active');
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id, status) VALUES ('Alice', 'Brown', 'abrown@example.com', 75000, '2021-03-10', 2, 'Active');
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id, status) VALUES ('Bob', 'Wilson', 'bwilson@example.com', 88000, '2018-11-05', 3, 'Active');
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id, status) VALUES ('Charlie', 'Davis', 'cdavis@example.com', 95000, '2017-09-30', 5, 'Active');

INSERT INTO projects (project_name, start_date, end_date, priority, description) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'Migrating on-prem to cloud');
INSERT INTO projects (project_name, start_date, end_date, priority, description) VALUES ('Website Redesign', '2023-06-01', '2023-09-01', 2, 'Revamping the landing page');
INSERT INTO projects (project_name, start_date, end_date, priority, description) VALUES ('Database Upgrade', '2023-02-15', '2023-05-15', 1, 'PostgreSQL migration');
INSERT INTO projects (project_name, start_date, end_date, priority, description) VALUES ('Mobile App Dev', '2023-08-01', '2024-02-01', 3, 'New mobile application');
INSERT INTO projects (project_name, start_date, end_date, priority, description) VALUES ('API Integration', '2023-10-01', '2024-01-01', 2, 'Integrating third party APIs');

INSERT INTO project_members (project_id, emp_id, role_assigned) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, emp_id, role_assigned) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, emp_id, role_assigned) VALUES (2, 3, 'Designer');
INSERT INTO project_members (project_id, emp_id, role_assigned) VALUES (3, 1, 'Database Admin');
INSERT INTO project_members (project_id, emp_id, role_assigned) VALUES (5, 4, 'Analyst');

INSERT INTO project_tasks (project_id, task_name, due_date, is_completed, estimated_hours) VALUES (1, 'Requirement Analysis', '2023-02-01', TRUE, 40);
INSERT INTO project_tasks (project_id, task_name, due_date, is_completed, estimated_hours) VALUES (1, 'Architecture Design', '2023-03-01', TRUE, 80);
INSERT INTO project_tasks (project_id, task_name, due_date, is_completed, estimated_hours) VALUES (2, 'UI Mockups', '2023-07-01', FALSE, 60);
INSERT INTO project_tasks (project_id, task_name, due_date, is_completed, estimated_hours) VALUES (3, 'Backup Database', '2023-03-01', TRUE, 10);
INSERT INTO project_tasks (project_id, task_name, due_date, is_completed, estimated_hours) VALUES (5, 'API Documentation', '2023-11-01', FALSE, 30);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 5;

UPDATE projects SET budget_estimate = 50000.00 WHERE project_id = 1;
UPDATE projects SET budget_estimate = 25000.00 WHERE project_id = 2;
UPDATE projects SET budget_estimate = 10000.00 WHERE project_id = 3;
UPDATE projects SET budget_estimate = 75000.00 WHERE project_id = 4;
UPDATE projects SET budget_estimate = 30000.00 WHERE project_id = 5;

UPDATE project_tasks SET priority_level = 'High' WHERE task_id = 1;
UPDATE project_tasks SET priority_level = 'Medium' WHERE task_id = 2;
UPDATE project_tasks SET priority_level = 'High' WHERE task_id = 3;
UPDATE project_tasks SET priority_level = 'Low' WHERE task_id = 4;
UPDATE project_tasks SET priority_level = 'Medium' WHERE task_id = 5;

UPDATE departments SET internal_code = 'ENG01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'HR01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'MKT01' WHERE dept_id = 3;
UPDATE departments SET internal_code = 'SLS01' WHERE dept_id = 4;
UPDATE departments SET internal_code = 'RES01' WHERE dept_id = 5;

ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET DEFAULT 0;

INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id) VALUES ('David', 'Miller', 'dmiller@example.com', 70000, '2022-05-10', 4);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id) VALUES ('Eve', 'Garcia', 'egarcia@example.com', 82000, '2022-08-15', 5);
INSERT INTO projects (project_name, start_date, end_date, priority, description) VALUES ('Data Warehouse', '2024-01-01', '2024-12-31', 1, 'Building central DWH');
INSERT INTO project_tasks (project_id, task_name, due_date, is_completed, estimated_hours) VALUES (6, 'Schema Design', '2024-02-01', FALSE, 100);

REVOKE ALL PRIVILEGES ON TABLE departments FROM analyst_user;
GRANT SELECT ON departments TO analyst_user;
REVOKE ALL PRIVILEGES ON TABLE project_tasks FROM manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;

ALTER TABLE employees RENAME COLUMN email TO contact_email;
ALTER TABLE projects RENAME COLUMN description TO project_summary;
ALTER TABLE departments RENAME COLUMN dept_name TO department_name;

SELECT * FROM employees WHERE salary > 80000;
SELECT * FROM projects WHERE priority = 1;
SELECT * FROM departments WHERE budget > 200000;

COMMIT;