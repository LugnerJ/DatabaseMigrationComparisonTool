DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    full_name TEXT NOT NULL,
    email TEXT UNIQUE,
    salary NUMERIC(12, 2),
    hire_date DATE,
    job_title TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    manager_id INTEGER REFERENCES employees(id),
    deadline DATE,
    priority INTEGER,
    status TEXT
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name TEXT,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT ON project_members TO employee_role;
GRANT SELECT, UPDATE(is_completed) ON project_tasks TO employee_role;

GRANT manager_role TO app_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Support', 100000.00, 'Building D');

INSERT INTO employees (department_id, full_name, email, salary, hire_date, job_title) VALUES (1, 'Alice Smith', 'alice@company.com', 95000.00, '2020-01-15', 'Lead Engineer');
INSERT INTO employees (department_id, full_name, email, salary, hire_date, job_title) VALUES (1, 'Bob Jones', 'bob@company.com', 85000.00, '2021-03-22', 'Software Developer');
INSERT INTO employees (department_id, full_name, email, salary, hire_date, job_title) VALUES (2, 'Charlie Brown', 'charlie@company.com', 70000.00, '2019-11-01', 'Marketing Manager');
INSERT INTO employees (department_id, full_name, email, salary, hire_date, job_title) VALUES (3, 'Diana Prince', 'diana@company.com', 65000.00, '2022-05-10', 'HR Specialist');
INSERT INTO employees (department_id, full_name, email, salary, hire_date, job_title) VALUES (4, 'Edward Norton', 'ed@company.com', 90000.00, '2018-07-30', 'Financial Analyst');

INSERT INTO projects (title, manager_id, deadline, priority, status) VALUES ('Cloud Migration', 1, '2024-12-31', 1, 'In Progress');
INSERT INTO projects (title, manager_id, deadline, priority, status) VALUES ('Website Redesign', 3, '2024-06-30', 2, 'Planned');
INSERT INTO projects (title, manager_id, deadline, priority, status) VALUES ('Payroll Audit', 5, '2024-08-15', 3, 'Pending');

INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Project Manager');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (2, 3, 'Project Lead');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (3, 5, 'Auditor');

INSERT INTO project_tasks (project_id, assigned_to, description, due_date, is_completed) VALUES (1, 1, 'Architecture Design', '2024-02-01', TRUE);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, is_completed) VALUES (1, 2, 'Database Schema', '2024-03-01', FALSE);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, is_completed) VALUES (2, 3, 'Asset Collection', '2024-04-01', FALSE);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, is_completed) VALUES (3, 5, 'Compliance Check', '2024-07-01', FALSE);

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN cost_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN phone_number TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Main Office';
ALTER TABLE projects RENAME COLUMN deadline TO end_date;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

UPDATE employees SET active = TRUE WHERE id > 0;
UPDATE projects SET cost_estimate = 10000.00 WHERE id = 1;
UPDATE projects SET cost_estimate = 5000.00 WHERE id = 2;
UPDATE projects SET cost_estimate = 2000.00 WHERE id = 3;
UPDATE departments SET phone_number = '555-0101' WHERE id = 1;
UPDATE departments SET phone_number = '555-0102' WHERE id = 2;
UPDATE departments SET phone_number = '555-0103' WHERE id = 3;
UPDATE departments SET phone_number = '555-0104' WHERE id = 4;
UPDATE departments SET phone_number = '555-0105' WHERE id = 5;
UPDATE project_tasks SET priority_score = 10 WHERE project_id = 1;
UPDATE project_tasks SET priority_score = 5 WHERE project_id = 2;
UPDATE project_tasks SET priority_score = 8 WHERE project_id = 3;

COMMENT ON TABLE employees IS 'Table for company employees';
COMMENT ON TABLE projects IS 'Table for active and planned projects';
COMMENT ON COLUMN employees.salary IS 'Annual base salary in USD';
COMMENT ON COLUMN projects.end_date IS 'Target project completion date';
COMMENT ON COLUMN departments.budget IS 'Annual department budget allocation';

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_mgr ON projects(manager_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);
CREATE INDEX idx_dept_name ON departments(name);

VACUUM ANALYZE employees;
VACUUM ANALYZE projects;
VACUUM ANALYZE departments;
VACUUM ANALYZE project_tasks;
VACUUM ANALYZE project_members;