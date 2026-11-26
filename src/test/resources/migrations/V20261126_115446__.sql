DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    established_date DATE
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    status VARCHAR(50),
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(100),
    allocation_percentage INTEGER
);
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
INSERT INTO departments (name, budget, location, established_date) VALUES ('Engineering', 500000.00, 'Building A', '2020-01-01');
INSERT INTO departments (name, budget, location, established_date) VALUES ('Marketing', 250000.00, 'Building B', '2021-06-15');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 2, 75000, 'Marketing Specialist');
INSERT INTO projects (title, description, start_date, department_id, priority_level) VALUES ('System Migration', 'Migrate DB to Postgres', '2023-01-01', 1, 1);
INSERT INTO projects (title, description, start_date, department_id, priority_level) VALUES ('Social Media Campaign', 'Q3 Marketing push', '2023-08-01', 2, 2);
INSERT INTO project_tasks (project_id, title, status, due_date, assigned_to) VALUES (1, 'Initial Schema', 'Completed', '2023-02-01 12:00:00', 1);
INSERT INTO project_tasks (project_id, title, status, due_date, assigned_to) VALUES (1, 'Data Import', 'In Progress', '2023-12-31 23:59:59', 1);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Schema design looks good.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Waiting for source data.');
INSERT INTO project_assignments (employee_id, project_id, role, allocation_percentage) VALUES (1, 1, 'Architect', 100);
INSERT INTO project_assignments (employee_id, project_id, role, allocation_percentage) VALUES (2, 2, 'Coordinator', 50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_report TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN role SET DEFAULT 'General';
ALTER TABLE departments RENAME COLUMN internal_code TO department_code;
ALTER TABLE employees RENAME COLUMN phone_number TO contact_number;
ALTER TABLE projects RENAME COLUMN progress_report TO status_update;
ALTER TABLE project_tasks RENAME COLUMN priority_label TO urgency;
ALTER TABLE task_comments RENAME COLUMN is_flagged TO flagged;
ALTER TABLE project_assignments RENAME COLUMN start_date TO assignment_start;
ALTER TABLE departments ALTER COLUMN department_code TYPE VARCHAR(50);
ALTER TABLE employees ALTER COLUMN contact_number TYPE VARCHAR(30);
ALTER TABLE projects ALTER COLUMN status_update TYPE VARCHAR(1000);
ALTER TABLE project_tasks ALTER COLUMN urgency TYPE VARCHAR(30);
ALTER TABLE task_comments ALTER COLUMN flagged TYPE BOOLEAN;
ALTER TABLE project_assignments ALTER COLUMN assignment_start TYPE DATE;
ALTER TABLE departments ADD COLUMN legacy_id INTEGER;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ALTER COLUMN legacy_id SET DEFAULT 0;
ALTER TABLE employees ALTER COLUMN active_status SET NOT NULL;
ALTER TABLE projects ALTER COLUMN budget_estimate SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE task_comments ALTER COLUMN importance_score SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN end_date SET DEFAULT '9999-12-31';
ALTER TABLE departments RENAME COLUMN legacy_id TO old_id;
ALTER TABLE employees RENAME COLUMN active_status TO is_active;
ALTER TABLE projects RENAME COLUMN budget_estimate TO total_budget;
ALTER TABLE project_tasks RENAME COLUMN estimated_hours TO hours_required;
ALTER TABLE task_comments RENAME COLUMN importance_score TO priority;
ALTER TABLE project_assignments RENAME COLUMN end_date TO completion_date;
ALTER TABLE departments ALTER COLUMN old_id TYPE INTEGER;
ALTER TABLE employees ALTER COLUMN is_active TYPE BOOLEAN;
ALTER TABLE projects ALTER COLUMN total_budget TYPE NUMERIC(18, 2);
ALTER TABLE project_tasks ALTER COLUMN hours_required TYPE INTEGER;
ALTER TABLE task_comments ALTER COLUMN priority TYPE INTEGER;
ALTER TABLE project_assignments ALTER COLUMN completion_date TYPE DATE;