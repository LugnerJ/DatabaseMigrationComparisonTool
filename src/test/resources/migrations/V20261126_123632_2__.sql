DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    location_city VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    performance_score INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employee_details(emp_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_assigned VARCHAR(50),
    hours_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_details TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (dept_name, dept_code, location_city) VALUES ('Engineering', 'ENG', 'New York');
INSERT INTO departments (dept_name, dept_code, location_city) VALUES ('Human Resources', 'HR', 'Chicago');
INSERT INTO departments (dept_name, dept_code, location_city) VALUES ('Finance', 'FIN', 'Boston');
INSERT INTO departments (dept_name, dept_code, location_city) VALUES ('Marketing', 'MKT', 'Austin');
INSERT INTO departments (dept_name, dept_code, location_city) VALUES ('Operations', 'OPS', 'Seattle');

INSERT INTO employee_details (first_name, last_name, email, dept_id, salary, performance_score) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, 5);
INSERT INTO employee_details (first_name, last_name, email, dept_id, salary, performance_score) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, 88000, 4);
INSERT INTO employee_details (first_name, last_name, email, dept_id, salary, performance_score) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 72000, 3);
INSERT INTO employee_details (first_name, last_name, email, dept_id, salary, performance_score) VALUES ('David', 'Davis', 'david@company.com', 3, 105000, 5);

INSERT INTO projects (title, budget, status, manager_id) VALUES ('Alpha System Upgrade', 50000.00, 'in-progress', 1);
INSERT INTO projects (title, budget, status, manager_id) VALUES ('Global HR Portal', 25000.00, 'planned', 3);
INSERT INTO projects (title, budget, status, manager_id) VALUES ('Q4 Financial Audit', 15000.00, 'in-progress', 4);

INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, is_completed) VALUES (1, 'Refactor Database Schema', 1, 2, FALSE);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, is_completed) VALUES (1, 'Update API Documentation', 2, 1, TRUE);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, is_completed) VALUES (2, 'Implement LDAP Auth', 1, 3, FALSE);

ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN remote_worker BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

UPDATE employee_details SET remote_worker = TRUE WHERE emp_id = 1;
UPDATE projects SET priority_level = 'high' WHERE status = 'in-progress';
UPDATE departments SET budget_limit = 500000.00 WHERE dept_code = 'ENG';
UPDATE project_tasks SET estimated_hours = 40 WHERE priority = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE priority = 2;

CREATE INDEX idx_emp_dept ON employee_details(dept_id);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);
CREATE INDEX idx_dept_code ON departments(dept_code);
CREATE INDEX idx_project_status ON projects(status);

ALTER TABLE project_tasks RENAME COLUMN task_description TO title;
ALTER TABLE departments RENAME COLUMN location_city TO office_location;
ALTER TABLE employee_details RENAME COLUMN performance_score TO rating;
ALTER TABLE project_members RENAME COLUMN role_assigned TO designation;
ALTER TABLE projects RENAME COLUMN budget TO total_budget;

ALTER TABLE employee_details ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN total_budget SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_members ALTER COLUMN hours_allocated SET DEFAULT 0