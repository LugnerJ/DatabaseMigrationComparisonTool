DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS editor_role;
DROP ROLE IF EXISTS app_user_new;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget DECIMAL(15, 2),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP
);

CREATE TABLE project_members (
    user_id INTEGER REFERENCES users(id),
    project_id INTEGER REFERENCES projects(id),
    role VARCHAR(50),
    PRIMARY KEY (user_id, project_id)
);

CREATE TABLE task_assignments (
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (task_id, user_id)
);

CREATE TABLE task_attachments (
    attachment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    file_path TEXT NOT NULL,
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    file_size_bytes BIGINT
);

CREATE ROLE analyst_role;
CREATE ROLE editor_role;
CREATE USER app_user_new WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO editor_role;
GRANT editor_role TO app_user_new;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');

INSERT INTO users (username, email, department_id) VALUES ('alice_dev', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob_hr', 'bob@company.com', 2);
INSERT INTO users (username, email, department_id) VALUES ('charlie_mkt', 'charlie@company.com', 3);
INSERT INTO users (username, email, department_id) VALUES ('diana_fin', 'diana@company.com', 4);
INSERT INTO users (username, email, department_id) VALUES ('edward_sls', 'edward@company.com', 5);

INSERT INTO projects (name, budget, start_date, end_date, department_id) VALUES ('Cloud Migration', 50000.00, '2024-01-01', '2024-06-30', 1);
INSERT INTO projects (name, budget, start_date, end_date, department_id) VALUES ('Recruitment Drive', 15000.00, '2024-02-01', '2024-04-01', 2);
INSERT INTO projects (name, budget, start_date, end_date, department_id) VALUES ('Brand Awareness', 30000.00, '2024-03-01', '2024-09-01', 3);

INSERT INTO tasks (project_id, title, description, priority, status) VALUES (1, 'Setup Database', 'Configure PostgreSQL cluster', 1, 'in-progress');
INSERT INTO tasks (project_id, title, description, priority, status) VALUES (1, 'API Documentation', 'Write swagger specs', 2, 'pending');
INSERT INTO tasks (project_id, title, description, priority, status) VALUES (2, 'Screen Candidates', 'Interview shortlisted leads', 1, 'pending');

INSERT INTO project_members (user_id, project_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (user_id, project_id, role) VALUES (2, 2, 'Manager');
INSERT INTO project_members (user_id, project_id, role) VALUES (3, 3, 'Specialist');

INSERT INTO task_assignments (task_id, user_id) VALUES (1, 1);
INSERT INTO task_assignments (task_id, user_id) VALUES (2, 1);
INSERT INTO task_assignments (task_id, user_id) VALUES (3, 2);

INSERT INTO task_attachments (task_id, file_path, file_size_bytes) VALUES (1, '/docs/schema.sql', 2048);
INSERT INTO task_attachments (task_id, file_path, file_size_bytes) VALUES (1, '/docs/config.yaml', 1024);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'active';
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN budget_limit DECIMAL(15, 2);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE task_attachments ADD COLUMN uploader_id INTEGER REFERENCES users(id);
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES users(id);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN joined_at DATE DEFAULT CURRENT_DATE;
ALTER TABLE task_attachments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN head_id INTEGER REFERENCES users(id);
ALTER TABLE users ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN closed_at TIMESTAMP;
ALTER TABLE project_members ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE task_attachments ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(id);
ALTER TABLE users ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency VARCHAR(3) DEFAULT 'USD';
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER REFERENCES tasks(id);
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE task_attachments ADD COLUMN storage_type VARCHAR(20) DEFAULT 'S3';
ALTER TABLE departments ADD COLUMN website_url TEXT;
ALTER TABLE users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);