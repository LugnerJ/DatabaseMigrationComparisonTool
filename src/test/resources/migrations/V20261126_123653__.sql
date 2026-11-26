DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_in_project VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Marketing', 'Chicago', 250000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Human Resources', 'Austin', 150000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Sales', 'San Francisco', 300000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Finance', 'Boston', 400000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('Alice', 'Smith', 'alice.s@corp.com', '2020-01-15', 85000.00, 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('Bob', 'Jones', 'bob.j@corp.com', '2021-03-22', 72000.00, 1, 'Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('Charlie', 'Brown', 'charlie.b@corp.com', '2019-11-10', 65000.00, 2, 'Coordinator');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('Diana', 'Prince', 'diana.p@corp.com', '2022-05-01', 95000.00, 4, 'Manager');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('Edward', 'Norton', 'ed.n@corp.com', '2023-02-14', 60000.00, 3, 'Specialist');

INSERT INTO projects (project_name, start_date, end_date, status, priority_level) VALUES ('Database Migration', '2024-01-01', '2024-06-30', 'in-progress', 1);
INSERT INTO projects (project_name, start_date, end_date, status, priority_level) VALUES ('Cloud Transition', '2024-02-01', '2024-12-31', 'planned', 2);
INSERT INTO projects (project_name, start_date, end_date, status, priority_level) VALUES ('Employee Portal', '2023-09-01', '2024-03-31', 'completed', 3);
INSERT INTO projects (project_name, start_date, end_date, status, priority_level) VALUES ('Marketing Overhaul', '2024-04-01', '2024-09-30', 'planned', 2);
INSERT INTO projects (project_name, start_date, end_date, status, priority_level) VALUES ('Financial Audit', '2024-01-15', '2024-04-15', 'in-progress', 1);

INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, actual_hours, due_date) VALUES (1, 'Initial Schema Design', 1, 40, 35, '2024-02-15');
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, actual_hours, due_date) VALUES (1, 'Data Cleaning', 2, 80, 75, '2024-03-01');
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, actual_hours, due_date) VALUES (2, 'AWS Environment Setup', 1, 120, 100, '2024-05-01');
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, actual_hours, due_date) VALUES (3, 'UI Wireframes', 3, 60, 60, '2023-11-15');
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, actual_hours, due_date) VALUES (5, 'Prepare Tax Documents', 4, 100, 90, '2024-03-15');

INSERT INTO project_assignments (emp_id, project_id, role_in_project) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (emp_id, project_id, role_in_project) VALUES (2, 1, 'Developer');
INSERT INTO project_assignments (emp_id, project_id, role_in_project) VALUES (1, 2, 'Lead Architect');
INSERT INTO project_assignments (emp_id, project_id, role_in_project) VALUES (3, 3, 'Designer');
INSERT INTO project_assignments (emp_id, project_id, role_in_project) VALUES (4, 5, 'Project Manager');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN budget NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(10);
ALTER TABLE departments ADD COLUMN phone_extension INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN status_code CHAR(1);
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN closure_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN comment_log TEXT;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);

UPDATE employees SET phone_number = '555-0101', address = '123 Maple St' WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102', address = '456 Oak St' WHERE emp_id = 2;
UPDATE employees SET phone_number = '555-0103', address = '789 Pine St' WHERE emp_id = 3;
UPDATE employees SET phone_number = '555-0104', address = '321 Elm St' WHERE emp_id = 4;
UPDATE employees SET phone_number = '555-0105', address = '654 Birch St' WHERE emp_id = 5;

UPDATE projects SET budget = 100000.00 WHERE project_id = 1;
UPDATE projects SET budget = 250000.00 WHERE project_id = 2;
UPDATE projects SET budget = 50000.00 WHERE project_id = 3;
UPDATE projects SET budget = 75000.00 WHERE project_id = 4;
UPDATE projects SET budget = 20000.00 WHERE project_id = 5;

UPDATE project_tasks SET priority = 'High' WHERE task_id = 1;
UPDATE project_tasks SET priority = 'Medium' WHERE task_id = 2;
UPDATE project_tasks SET priority = 'High' WHERE task_id = 3;
UPDATE project_tasks SET priority = 'Low' WHERE task_id = 4;
UPDATE project_tasks SET priority = 'High' WHERE task_id = 5;

UPDATE departments SET phone_extension = 101, region = 'North' WHERE dept_id = 1;
UPDATE departments SET phone_extension = 102, region = 'Midwest' WHERE dept_id = 2;
UPDATE departments SET phone_extension = 103, region = 'South' WHERE dept_id = 3;
UPDATE departments SET phone_extension = 104, region = 'West' WHERE dept_id = 4;
UPDATE departments SET phone_extension = 105, region = 'East' WHERE dept_id = 5;

GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_task_emp ON project_tasks(assigned_to);
CREATE INDEX idx_assign_emp ON project_assignments(emp_id);
CREATE INDEX idx_assign_proj ON project_assignments(project_id);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_dept_name ON departments(dept_name);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_projects_priority ON projects(priority_level);

SELECT 1;