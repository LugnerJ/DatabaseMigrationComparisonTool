DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS alice_admin;
DROP USER IF EXISTS bob_dev;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name TEXT NOT NULL,
    office_location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title TEXT NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_attachments (
    attachment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    file_name TEXT,
    file_path TEXT,
    upload_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;

CREATE USER alice_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO alice_admin;
GRANT developer_role TO bob_dev;

ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE departments ADD COLUMN head_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN meeting_room_count INTEGER;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(18, 2);
ALTER TABLE projects ADD COLUMN region TEXT;
ALTER TABLE tasks ADD COLUMN severity TEXT;
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE task_attachments ADD COLUMN mime_type TEXT;
ALTER TABLE task_attachments ADD COLUMN size_bytes BIGINT;
ALTER TABLE task_attachments ADD COLUMN uploader_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN phase_id INTEGER;

INSERT INTO departments (department_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Alice', 'Admin', 'alice@company.com', 1, 'CTO');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Bob', 'Developer', 'bob@company.com', 1, 'Senior Dev');

INSERT INTO projects (project_name, status) VALUES ('Cloud Migration', 'in-progress');
INSERT INTO projects (project_name, status) VALUES ('Data Analytics', 'planned');

INSERT INTO tasks (project_id, title, description, severity) VALUES (1, 'Refactor DB', 'Update schema definitions', 'high');
INSERT INTO tasks (project_id, title, description, severity) VALUES (1, 'Fix Auth', 'Improve session management', 'critical');

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Starting this work today.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Need more requirements on session duration.');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Project Manager');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Lead Developer');