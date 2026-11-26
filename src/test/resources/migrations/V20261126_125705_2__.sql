DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_auth;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS viewer_role;
DROP ROLE IF EXISTS app_admin;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name TEXT NOT NULL,
    office_location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_code TEXT UNIQUE NOT NULL,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employee_details(employee_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_details(employee_id),
    role_description TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    account_created TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE viewer_role;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO viewer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

INSERT INTO departments (department_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Marketing', 'Building C', 300000.00);

INSERT INTO employee_details (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Alice', 'Smith', 'alice@example.com', '2020-01-15', 1, 95000);
INSERT INTO employee_details (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Bob', 'Jones', 'bob@example.com', '2019-03-22', 1, 88000);
INSERT INTO employee_details (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@example.com', '2021-07-10', 2, 72000);
INSERT INTO employee_details (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Diana', 'Prince', 'diana@example.com', '2022-05-05', 3, 85000);
INSERT INTO employee_details (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Edward', 'Norton', 'edward@example.com', '2018-11-12', 1, 92000);

INSERT INTO projects (project_code, project_name, start_date, end_date, status, priority) VALUES ('PRJ-001', 'Cloud Migration', '2023-01-01', '2023-12-31', 'active', 1);
INSERT INTO projects (project_code, project_name, start_date, end_date, status, priority) VALUES ('PRJ-002', 'HR Portal Upgrade', '2023-06-01', '2024-06-01', 'planned', 2);
INSERT INTO projects (project_code, project_name, start_date, end_date, status, priority) VALUES ('PRJ-003', 'Marketing Analytics', '2023-09-01', '2024-09-01', 'active', 3);

INSERT INTO project_tasks (project_id, task_name, description, assigned_to, due_date) VALUES (1, 'Setup AWS', 'Initial cloud infrastructure setup', 1, '2023-02-01 10:00:00+00');
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, due_date) VALUES (1, 'Data Migration', 'Moving legacy databases', 2, '2023-03-01 10:00:00+00');
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, due_date) VALUES (2, 'Design UX', 'UI design for HR portal', 3, '2023-07-01 10:00:00+00');
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, due_date) VALUES (3, 'Run Ad Campaign', 'Initial launch ads', 4, '2023-10-01 10:00:00+00');
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, due_date) VALUES (1, 'Security Review', 'Pentest infrastructure', 5, '2023-12-01 10:00:00+00');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'DBA Specialist');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Project Coordinator');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 4, 'Marketing Lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 5, 'Security Officer');

ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE employee_details ADD COLUMN middle_name TEXT;
ALTER TABLE projects ADD COLUMN budget_limit INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_project BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;

UPDATE departments SET description = 'Main Engineering Hub' WHERE department_id = 1;
UPDATE departments SET description = 'HR Department' WHERE department_id = 2;
UPDATE departments SET description = 'Marketing and Sales' WHERE department_id = 3;
UPDATE employee_details SET middle_name = 'J' WHERE employee_id = 1;
UPDATE projects SET budget_limit = 100000 WHERE project_id = 1;
UPDATE projects SET budget_limit = 50000 WHERE project_id = 2;
UPDATE projects SET budget_limit = 75000 WHERE project_id = 3;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 80 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 3;
UPDATE project_tasks SET estimated_hours = 10 WHERE task_id = 4;
UPDATE project_tasks SET estimated_hours = 30 WHERE task_id = 5;
UPDATE project_assignments SET is_primary_project = TRUE WHERE assignment_id = 1;
UPDATE project_assignments SET is_primary_project = TRUE WHERE assignment_id = 3;
UPDATE project_assignments SET is_primary_project = TRUE WHERE assignment_id = 4;

CREATE INDEX idx_employee_email ON employee_details(email);
CREATE INDEX idx_project_code ON projects(project_code);
CREATE INDEX idx_task_duedate ON project_tasks(due_date);
CREATE INDEX idx_assignment_employee ON project_assignments(employee_id);

GRANT manager_role TO app_admin;
GRANT viewer_role TO manager_role;

SELECT count(*) FROM departments;
SELECT count(*) FROM employee_details;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM project_assignments;
SELECT count(*) FROM users_auth;

COMMIT;