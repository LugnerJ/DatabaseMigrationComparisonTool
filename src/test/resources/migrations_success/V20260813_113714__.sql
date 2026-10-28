DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_profiles (
    emp_id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    deadline DATE,
    priority_level INTEGER,
    status_code VARCHAR(50)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employee_profiles(emp_id),
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER
);
CREATE TABLE task_logs (
    log_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    entry_date TIMESTAMP,
    note VARCHAR(1000)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_profiles(emp_id),
    role_name VARCHAR(100)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON task_logs TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
INSERT INTO departments (dept_name, dept_code, budget_allocation) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (dept_name, dept_code, budget_allocation) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO employee_profiles (full_name, email, dept_id, hire_date) VALUES ('Alice Smith', 'alice@company.com', 1, '2022-01-15');
INSERT INTO employee_profiles (full_name, email, dept_id, hire_date) VALUES ('Bob Jones', 'bob@company.com', 2, '2023-03-10');
INSERT INTO projects (title, deadline, priority_level, status_code) VALUES ('Core Migration', '2025-12-31', 1, 'IN_PROGRESS');
INSERT INTO projects (title, deadline, priority_level, status_code) VALUES ('Campaign Launch', '2025-06-30', 2, 'PLANNED');
INSERT INTO tasks (project_id, assigned_to, task_description, estimated_hours) VALUES (1, 1, 'Database Schema Refactoring', 40);
INSERT INTO tasks (project_id, assigned_to, task_description, estimated_hours) VALUES (2, 2, 'Drafting Market Copy', 20);
INSERT INTO task_logs (task_id, entry_date, note) VALUES (1, CURRENT_TIMESTAMP, 'Started initial refactoring');
INSERT INTO task_logs (task_id, entry_date, note) VALUES (2, CURRENT_TIMESTAMP, 'Brainstorming session');
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (2, 2, 'Content Strategist');
ALTER TABLE departments ADD COLUMN internal_contact VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN years_experience INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
UPDATE departments SET internal_contact = 'Contact Office' WHERE dept_code = 'ENG';
UPDATE employee_profiles SET years_experience = 5 WHERE emp_id = 1;
UPDATE projects SET sponsor_name = 'Executive Board' WHERE project_id = 1;
UPDATE tasks SET severity_level = 'HIGH' WHERE task_id = 1;
CREATE INDEX idx_emp_dept ON employee_profiles(dept_id);
CREATE INDEX idx_task_project ON tasks(project_id);
CREATE INDEX idx_project_status ON projects(status_code);
CREATE INDEX idx_assignment_emp ON project_assignments(emp_id);
CREATE INDEX idx_log_task ON task_logs(task_id);
SELECT count(*) FROM departments;
SELECT count(*) FROM employee_profiles;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;
SELECT count(*) FROM project_assignments;
SELECT count(*) FROM task_logs;