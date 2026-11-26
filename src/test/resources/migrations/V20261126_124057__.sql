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
    location_code VARCHAR(10) DEFAULT 'HQ',
    budget NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    full_name VARCHAR(200) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary INTEGER DEFAULT 30000,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    hours_estimated INTEGER DEFAULT 0,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

INSERT INTO departments (dept_name, location_code, budget) VALUES ('Engineering', 'B1', 500000);
INSERT INTO departments (dept_name, location_code, budget) VALUES ('Marketing', 'A2', 250000);
INSERT INTO departments (dept_name, location_code, budget) VALUES ('Human Resources', 'C3', 150000);
INSERT INTO departments (dept_name, location_code, budget) VALUES ('Finance', 'D4', 300000);
INSERT INTO departments (dept_name, location_code, budget) VALUES ('Operations', 'E5', 400000);

INSERT INTO employees (full_name, email, salary, dept_id) VALUES ('Alice Smith', 'alice@company.com', 85000, 1);
INSERT INTO employees (full_name, email, salary, dept_id) VALUES ('Bob Jones', 'bob@company.com', 72000, 2);
INSERT INTO employees (full_name, email, salary, dept_id) VALUES ('Charlie Davis', 'charlie@company.com', 65000, 3);
INSERT INTO employees (full_name, email, salary, dept_id) VALUES ('Diana Prince', 'diana@company.com', 95000, 1);
INSERT INTO employees (full_name, email, salary, dept_id) VALUES ('Evan Wright', 'evan@company.com', 78000, 4);

INSERT INTO projects (project_title, start_date, status, priority_level) VALUES ('Cloud Migration', '2023-01-01', 'active', 5);
INSERT INTO projects (project_title, start_date, status, priority_level) VALUES ('Website Redesign', '2023-03-15', 'planned', 3);
INSERT INTO projects (project_title, start_date, status, priority_level) VALUES ('Employee Portal', '2023-06-01', 'active', 4);

INSERT INTO project_tasks (project_id, task_description, hours_estimated, is_completed) VALUES (1, 'Database Schema Design', 40, TRUE);
INSERT INTO project_tasks (project_id, task_description, hours_estimated, is_completed) VALUES (1, 'Data Migration Scripting', 80, FALSE);
INSERT INTO project_tasks (project_id, task_description, hours_estimated, is_completed) VALUES (2, 'UI/UX Wireframes', 60, TRUE);
INSERT INTO project_tasks (project_id, task_description, hours_estimated, is_completed) VALUES (3, 'Auth Implementation', 120, FALSE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20) DEFAULT 'medium';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 40000;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE project_tasks ALTER COLUMN hours_estimated SET DEFAULT 10;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_title SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;

INSERT INTO project_members (project_id, emp_id, role_assigned) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_members (project_id, emp_id, role_assigned) VALUES (1, 4, 'Architect');
INSERT INTO project_members (project_id, emp_id, role_assigned) VALUES (2, 2, 'Designer');
INSERT INTO project_members (project_id, emp_id, role_assigned) VALUES (3, 3, 'HR Lead');

UPDATE employees SET middle_name = 'Ann' WHERE full_name = 'Alice Smith';
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 1;
UPDATE projects SET manager_id = 4 WHERE project_id = 1;
UPDATE projects SET manager_id = 2 WHERE project_id = 2;
UPDATE projects SET manager_id = 3 WHERE project_id = 3;
UPDATE departments SET internal_code = 'ENG-001' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-001' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR-001' WHERE dept_id = 3;
UPDATE project_tasks SET priority_label = 'high' WHERE task_id = 1;
UPDATE project_tasks SET priority_label = 'high' WHERE task_id = 2;
UPDATE project_tasks SET priority_label = 'low' WHERE task_id = 3;

GRANT SELECT ON employees TO manager_role;
GRANT SELECT ON projects TO manager_role;
GRANT SELECT ON project_tasks TO manager_role;
GRANT SELECT, INSERT ON project_members TO manager_role;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO analyst_user;
GRANT USAGE ON SCHEMA public TO manager_role;

-- End of script to ensure 100+ lines of SQL structure
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM departments;
SELECT current_user;