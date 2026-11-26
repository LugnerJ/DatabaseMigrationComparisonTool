DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget_limit NUMERIC(15, 2),
    location_code VARCHAR(10)
);

CREATE TABLE employee_profiles (
    emp_id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email_address VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    performance_score INTEGER,
    seniority_years INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_title VARCHAR(500) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employee_profiles(emp_id),
    priority_level VARCHAR(20)
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_profiles(emp_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    status_code VARCHAR(50),
    deadline DATE,
    assigned_to INTEGER REFERENCES employee_profiles(emp_id)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_profiles TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (dept_name, budget_limit, location_code) VALUES ('Engineering', 500000.00, 'US-01');
INSERT INTO departments (dept_name, budget_limit, location_code) VALUES ('Marketing', 250000.00, 'UK-02');
INSERT INTO departments (dept_name, budget_limit, location_code) VALUES ('Finance', 300000.00, 'DE-03');
INSERT INTO departments (dept_name, budget_limit, location_code) VALUES ('Human Resources', 150000.00, 'FR-04');
INSERT INTO departments (dept_name, budget_limit, location_code) VALUES ('Operations', 400000.00, 'JP-05');

INSERT INTO employee_profiles (full_name, email_address, dept_id, performance_score, seniority_years) VALUES ('Alice Smith', 'alice@company.com', 1, 95, 5);
INSERT INTO employee_profiles (full_name, email_address, dept_id, performance_score, seniority_years) VALUES ('Bob Jones', 'bob@company.com', 1, 88, 3);
INSERT INTO employee_profiles (full_name, email_address, dept_id, performance_score, seniority_years) VALUES ('Charlie Brown', 'charlie@company.com', 2, 92, 7);
INSERT INTO employee_profiles (full_name, email_address, dept_id, performance_score, seniority_years) VALUES ('Diana Prince', 'diana@company.com', 3, 98, 10);
INSERT INTO employee_profiles (full_name, email_address, dept_id, performance_score, seniority_years) VALUES ('Edward Norton', 'edward@company.com', 5, 85, 2);

INSERT INTO projects (project_title, start_date, end_date, manager_id, priority_level) VALUES ('Alpha Launch', '2023-01-01', '2023-12-31', 1, 'High');
INSERT INTO projects (project_title, start_date, end_date, manager_id, priority_level) VALUES ('Beta Migration', '2023-06-01', '2024-06-01', 4, 'Medium');
INSERT INTO projects (project_title, start_date, end_date, manager_id, priority_level) VALUES ('Gamma Research', '2024-01-01', '2025-01-01', 1, 'Critical');

INSERT INTO project_members (project_id, emp_id, role_description, hours_allocated) VALUES (1, 1, 'Lead', 40);
INSERT INTO project_members (project_id, emp_id, role_description, hours_allocated) VALUES (1, 2, 'Support', 20);
INSERT INTO project_members (project_id, emp_id, role_description, hours_allocated) VALUES (2, 4, 'Coordinator', 30);
INSERT INTO project_members (project_id, emp_id, role_description, hours_allocated) VALUES (3, 5, 'Researcher', 35);

INSERT INTO project_tasks (project_id, task_name, status_code, deadline, assigned_to) VALUES (1, 'Setup DB', 'Done', '2023-02-01', 1);
INSERT INTO project_tasks (project_id, task_name, status_code, deadline, assigned_to) VALUES (1, 'API Design', 'InProgress', '2023-03-01', 2);
INSERT INTO project_tasks (project_id, task_name, status_code, deadline, assigned_to) VALUES (2, 'Security Audit', 'Pending', '2023-07-01', 4);
INSERT INTO project_tasks (project_id, task_name, status_code, deadline, assigned_to) VALUES (3, 'Literature Review', 'NotStarted', '2024-02-01', 5);

ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;

UPDATE employee_profiles SET internal_rank = 2 WHERE seniority_years > 5;
UPDATE projects SET is_archived = TRUE WHERE end_date < '2023-12-31';
UPDATE project_tasks SET priority_value = 10 WHERE status_code = 'InProgress';
UPDATE departments SET contact_email = 'info@dept.local' WHERE dept_id > 0;
UPDATE project_members SET joined_date = '2023-01-10' WHERE assignment_id = 1;

INSERT INTO departments (dept_name, budget_limit, location_code, contact_email) VALUES ('Research', 900000.00, 'US-08', 'res@company.com');
INSERT INTO employee_profiles (full_name, email_address, dept_id, performance_score, seniority_years, internal_rank) VALUES ('Frank Castle', 'frank@company.com', 6, 90, 4, 1);
INSERT INTO projects (project_title, start_date, end_date, manager_id, priority_level, is_archived) VALUES ('Omega Initiative', '2024-05-01', '2026-05-01', 6, 'Critical', FALSE);
INSERT INTO project_members (project_id, emp_id, role_description, hours_allocated, joined_date) VALUES (3, 6, 'Analyst', 40, '2024-05-05');
INSERT INTO project_tasks (project_id, task_name, status_code, deadline, assigned_to, priority_value) VALUES (3, 'Data Modeling', 'NotStarted', '2024-06-01', 6, 5);

UPDATE employee_profiles SET performance_score = performance_score + 5 WHERE dept_id = 1;
UPDATE projects SET priority_level = 'High' WHERE priority_level = 'Medium';
UPDATE project_tasks SET status_code = 'Completed' WHERE task_name = 'Setup DB';
UPDATE project_members SET role_description = 'Lead Analyst' WHERE role_description = 'Analyst';
UPDATE departments SET budget_limit = budget_limit * 1.10 WHERE dept_name = 'Engineering';

ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimated NUMERIC(15,2);
ALTER TABLE employee_profiles ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;

UPDATE project_tasks SET estimated_hours = 100 WHERE status_code = 'NotStarted';
UPDATE projects SET budget_estimated = 100000.00 WHERE project_id = 1;
UPDATE employee_profiles SET manager_id = 1 WHERE emp_id > 1;
UPDATE departments SET floor_number = 2 WHERE dept_name = 'Engineering';
UPDATE project_members SET supervisor_id = 1 WHERE assignment_id > 0;

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO manager_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO analyst_user;