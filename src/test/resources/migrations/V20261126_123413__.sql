DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(255),
    budget_code INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(id),
    priority INTEGER DEFAULT 1
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'pending'
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_attachments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    file_name VARCHAR(255),
    file_path TEXT,
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at DATE DEFAULT CURRENT_DATE
);
CREATE ROLE manager_role;
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT, INSERT ON project_tasks TO staff_user;
INSERT INTO departments (name, location, budget_code) VALUES ('Engineering', 'Floor 1', 1001);
INSERT INTO departments (name, location, budget_code) VALUES ('Human Resources', 'Floor 2', 1002);
INSERT INTO departments (name, location, budget_code) VALUES ('Marketing', 'Floor 3', 1003);
INSERT INTO departments (name, location, budget_code) VALUES ('Finance', 'Floor 4', 1004);
INSERT INTO departments (name, location, budget_code) VALUES ('Operations', 'Floor 5', 1005);
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 'CTO');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 'Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 'HR Lead');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('David', 'Davis', 'david@company.com', 3, 'Marketing Lead');
INSERT INTO projects (name, description, status, manager_id, priority) VALUES ('Migration V1', 'Database migration project', 'active', 1, 10);
INSERT INTO projects (name, description, status, manager_id, priority) VALUES ('Cloud Infra', 'Cloud setup', 'active', 2, 8);
INSERT INTO project_tasks (project_id, title, description, assigned_to, status) VALUES (1, 'Setup Tables', 'Define schema', 2, 'in-progress');
INSERT INTO project_tasks (project_id, title, description, assigned_to, status) VALUES (1, 'Insert Data', 'Seeding database', 2, 'pending');
INSERT INTO project_tasks (project_id, title, description, assigned_to, status) VALUES (2, 'Setup EC2', 'Provisioning', 1, 'pending');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial migration step started', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Tables created successfully', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Waiting for schema confirmation', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Infrastructure waiting on approval', 1);
INSERT INTO task_attachments (task_id, file_name, file_path) VALUES (1, 'schema.sql', '/docs/schema.sql');
INSERT INTO task_attachments (task_id, file_name, file_path) VALUES (2, 'data.csv', '/data/data.csv');
INSERT INTO task_attachments (task_id, file_name, file_path) VALUES (3, 'architecture.pdf', '/docs/arch.pdf');
ALTER TABLE departments ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN start_salary INTEGER;
ALTER TABLE projects ADD COLUMN cost_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_attachments ADD COLUMN file_size_bytes INTEGER;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN region_code SMALLINT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE task_attachments ADD COLUMN checksum VARCHAR(64);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE task_attachments ADD COLUMN uploader_ip VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN branch_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN blocked_by_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visible_to_clients BOOLEAN DEFAULT FALSE;
ALTER TABLE task_attachments ADD COLUMN mime_type VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_type VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER;
ALTER TABLE task_attachments ADD COLUMN storage_bucket VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN manager_approval_date DATE;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE employees ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reactions_json TEXT;
ALTER TABLE task_attachments ADD COLUMN public_link_token VARCHAR(128);
ALTER TABLE project_assignments ADD COLUMN project_role_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE employees ADD COLUMN training_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN archive_date DATE;
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN user_agent VARCHAR(255);
ALTER TABLE task_attachments ADD COLUMN download_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_group VARCHAR(50)