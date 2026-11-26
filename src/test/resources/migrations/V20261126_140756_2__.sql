DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL,
    location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    status TEXT DEFAULT 'active',
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name TEXT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status TEXT DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_name TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) 
VALUES ('John', 'Doe', 'john.doe@company.com', '2020-01-15', 85000.00, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) 
VALUES ('Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 92000.00, 1);

INSERT INTO projects (proj_name, start_date, manager_id, status) 
VALUES ('Cloud Migration', '2023-06-01', 1, 'in-progress');

INSERT INTO project_tasks (proj_id, task_name, priority, estimated_hours, assigned_to) 
VALUES (1, 'Database Schema Design', 1, 40, 2);
INSERT INTO project_tasks (proj_id, task_name, priority, estimated_hours, assigned_to) 
VALUES (1, 'API Documentation', 2, 20, 2);

INSERT INTO project_assignments (proj_id, emp_id, role) 
VALUES (1, 1, 'Lead Manager');
INSERT INTO project_assignments (proj_id, emp_id, role) 
VALUES (1, 2, 'Senior Developer');

ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN office_room TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN internal_code TEXT;

UPDATE employees SET phone_number = '555-0101', office_room = 'A101' WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102', office_room = 'A102' WHERE emp_id = 2;
UPDATE projects SET description = 'Moving legacy infrastructure to cloud', priority_level = 1 WHERE proj_id = 1;
UPDATE project_tasks SET completion_percentage = 50 WHERE task_id = 1;
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_id = 2;

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_proj_manager ON projects(manager_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);
CREATE INDEX idx_task_proj ON project_tasks(proj_id);

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO manager_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO developer_user;

INSERT INTO departments (dept_name, location, budget, internal_code) VALUES ('HR', 'London', 100000.00, 'HR-01');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, status) VALUES ('Alice', 'Brown', 'alice.b@company.com', '2022-07-01', 75000.00, 3, 'active');

UPDATE project_tasks SET completion_percentage = 100 WHERE task_id = 2;
UPDATE projects SET status = 'completed' WHERE proj_id = 1;

ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planned';

INSERT INTO projects (proj_name, start_date, manager_id, status, description, priority_level) 
VALUES ('New Website', '2024-01-01', 2, 'planned', 'Redesigning the company website', 2);

INSERT INTO project_tasks (proj_id, task_name, priority, estimated_hours, assigned_to, completion_percentage) 
VALUES (2, 'Drafting UI Designs', 1, 30, 2, 10);

ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT 'N/A';
ALTER TABLE departments ALTER COLUMN internal_code SET DEFAULT 'UNKNOWN';

VACUUM ANALYZE employees;
VACUUM ANALYZE projects;
VACUUM ANALYZE project_tasks;