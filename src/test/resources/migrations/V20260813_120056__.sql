DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS report_viewer;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(id),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500),
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(500),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(id)
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    created_by INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255)
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00), ('Marketing', 250000.00), ('Human Resources', 150000.00);
INSERT INTO employees (first_name, last_name, department_id, email, hire_date, salary) VALUES ('Alice', 'Smith', 1, 'alice@example.com', '2020-01-15', 95000), ('Bob', 'Jones', 1, 'bob@example.com', '2021-03-22', 88000), ('Charlie', 'Brown', 2, 'charlie@example.com', '2019-11-05', 72000);
INSERT INTO projects (title, description, start_date, status) VALUES ('Database Migration', 'Migrate legacy data to PostgreSQL 16', '2024-01-01', 'Active'), ('Cloud Transition', 'Move infrastructure to AWS', '2024-02-01', 'Planned');
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (1, 'Setup Schema', 1, 1), (1, 'Migrate Tables', 2, 2), (2, 'Backup Data', 1, 1);
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Schema Design', '2024-02-01'), (1, 'Data Import', '2024-03-01');
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Schema ready for review', 1), (2, 'Waiting for production access', 2);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect'), (1, 2, 'Developer'), (2, 1, 'Supervisor');
ALTER TABLE projects ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN location VARCHAR(255) DEFAULT 'Headquarters';
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN deadline TIMESTAMP;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN note TEXT;
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE DEFAULT CURRENT_DATE;
UPDATE departments SET budget = budget * 1.1 WHERE name = 'Engineering';
UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
UPDATE projects SET status = 'Completed' WHERE status = 'Active' AND start_date < '2024-01-01';
UPDATE tasks SET priority = 3 WHERE priority = 2;
UPDATE project_milestones SET is_completed = TRUE WHERE due_date < CURRENT_DATE;
UPDATE task_comments SET comment_text = 'Updated: ' || comment_text, edited = TRUE WHERE id = 1;
UPDATE project_assignments SET role_description = 'Senior ' || role_description WHERE employee_id = 1;
INSERT INTO departments (name, budget) VALUES ('Operations', 300000.00);
INSERT INTO employees (first_name, last_name, department_id, email, hire_date, salary) VALUES ('Diana', 'Prince', 3, 'diana@example.com', '2022-05-10', 82000);
INSERT INTO projects (title, description, start_date, status) VALUES ('Security Audit', 'Review compliance', '2024-05-01', 'Pending');
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (3, 'Run scans', 1, 3);
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (3, 'Final Report', '2024-06-01');
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (3, 'Initial run completed', 3);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 3, 'Security Analyst');
ALTER TABLE departments RENAME COLUMN budget TO annual_budget;
ALTER TABLE employees RENAME COLUMN salary TO base_salary;
ALTER TABLE tasks RENAME COLUMN title TO task_name;
ALTER TABLE projects RENAME COLUMN title TO project_name;
ALTER TABLE project_milestones RENAME COLUMN milestone_name TO phase_name;
ALTER TABLE task_comments RENAME COLUMN comment_text TO body;
ALTER TABLE project_assignments RENAME COLUMN role_description TO job_role;
INSERT INTO departments (name, annual_budget) VALUES ('Sales', 400000.00);
INSERT INTO employees (first_name, last_name, department_id, email, hire_date, base_salary) VALUES ('Eve', 'Adams', 4, 'eve@example.com', '2023-01-01', 75000);
INSERT INTO projects (project_name, description, start_date, status) VALUES ('Q3 Outreach', 'Increase sales volume', '2024-07-01', 'Planned');
INSERT INTO tasks (project_id, task_name, priority, assigned_to) VALUES (4, 'Client calls', 2, 4);
INSERT INTO project_milestones (project_id, phase_name, due_date) VALUES (4, 'Lead Gen', '2024-08-01');
INSERT INTO task_comments (task_id, body, created_by) VALUES (4, 'Calls scheduled', 4);
INSERT INTO project_assignments (project_id, employee_id, job_role) VALUES (4, 4, 'Sales Lead');