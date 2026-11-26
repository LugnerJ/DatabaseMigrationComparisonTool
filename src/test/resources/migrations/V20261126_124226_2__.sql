DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS data_entry_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    established_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code CHAR(5)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(50),
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority_level INTEGER,
    status VARCHAR(20)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    author_id INTEGER REFERENCES employees(id)
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation_type VARCHAR(10),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    db_user VARCHAR(50)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(100),
    assigned_date DATE
);

CREATE ROLE analyst_role;
CREATE ROLE data_entry_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON tasks TO analyst_role;

GRANT SELECT, INSERT, UPDATE ON tasks TO data_entry_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO data_entry_user;
GRANT SELECT ON projects TO data_entry_user;

INSERT INTO departments (dept_name, location, budget, established_date, internal_code) 
VALUES ('Engineering', 'New York', 5000000.00, '2020-01-01', 'ENG01');

INSERT INTO departments (dept_name, location, budget, established_date, internal_code) 
VALUES ('Marketing', 'Chicago', 2000000.00, '2020-02-01', 'MKT01');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title)
VALUES ('John', 'Doe', 'jdoe@example.com', 1, '2021-03-15', 85000, 'Lead Developer');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title)
VALUES ('Jane', 'Smith', 'jsmith@example.com', 1, '2021-04-10', 92000, 'Senior Architect');

INSERT INTO projects (project_name, start_date, end_date, department_id, priority_level, status)
VALUES ('Database Migration', '2023-01-01', '2023-12-31', 1, 1, 'In-Progress');

INSERT INTO tasks (project_id, title, description, assigned_to, due_date, estimated_hours, actual_hours, completion_percentage)
VALUES (1, 'Schema Design', 'Create core tables', 1, '2023-02-01', 40, 35, 100);

INSERT INTO tasks (project_id, title, description, assigned_to, due_date, estimated_hours, actual_hours, completion_percentage)
VALUES (1, 'User Roles', 'Setup security for new roles', 2, '2023-03-01', 20, 10, 50);

INSERT INTO task_comments (task_id, comment_text, author_id)
VALUES (1, 'Initial schema design completed.', 1);

INSERT INTO task_comments (task_id, comment_text, author_id)
VALUES (2, 'Starting work on roles today.', 2);

INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_date)
VALUES (1, 1, 'Lead', '2023-01-01');

INSERT INTO audit_logs (table_name, operation_type, db_user) VALUES ('tasks', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation_type, db_user) VALUES ('tasks', 'INSERT', 'admin');

ALTER TABLE departments ADD COLUMN internal_note TEXT;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN query_detail TEXT;
ALTER TABLE departments ADD COLUMN management_level INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_override NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN likes_count INTEGER DEFAULT 0;
ALTER TABLE audit_logs ADD COLUMN source_ip VARCHAR(45);
ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(200);
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN division_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN language_proficiency VARCHAR(50);
ALTER TABLE projects ADD COLUMN milestone_date DATE;
ALTER TABLE tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN node_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_tax_exempt BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN badge_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE audit_logs ADD COLUMN application_name VARCHAR(50);