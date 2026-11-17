DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS task_status_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'member',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    manager_id INTEGER REFERENCES users(id),
    budget NUMERIC(15, 2) DEFAULT 0.00,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planning'
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_attachments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    file_path TEXT NOT NULL,
    file_type VARCHAR(100),
    uploaded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_status_history (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    old_status VARCHAR(50),
    new_status VARCHAR(50),
    changed_by INTEGER REFERENCES users(id),
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');

INSERT INTO users (username, email, department_id, role) VALUES ('admin_user', 'admin@corp.com', 1, 'admin');
INSERT INTO users (username, email, department_id, role) VALUES ('dev_one', 'dev1@corp.com', 1, 'member');
INSERT INTO users (username, email, department_id, role) VALUES ('dev_two', 'dev2@corp.com', 1, 'member');

INSERT INTO projects (title, manager_id, budget, status) VALUES ('Migration Alpha', 1, 50000.00, 'active');
INSERT INTO projects (title, manager_id, budget, status) VALUES ('Market Expansion', 1, 120000.00, 'planning');

INSERT INTO tasks (project_id, title, description, assigned_to) VALUES (1, 'Setup DB', 'Initialize the primary production database', 2);
INSERT INTO tasks (project_id, title, description, assigned_to) VALUES (1, 'Build API', 'Construct internal RESTful interface', 3);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Database schema finalized.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 3, 'Drafting API documentation.');

INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 3, 'Backend Developer');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN budget_center VARCHAR(50);
ALTER TABLE task_attachments ADD COLUMN size_bytes BIGINT;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE users ADD COLUMN office_location VARCHAR(200);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES users(id);
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE task_status_history ADD COLUMN comment_log TEXT;
ALTER TABLE tasks ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE task_attachments ADD COLUMN uploader_ip VARCHAR(45);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3,2);
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN milestone_name VARCHAR(255);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE task_status_history ADD COLUMN duration_in_status INTERVAL;
ALTER TABLE projects ADD COLUMN deployment_url TEXT;
ALTER TABLE task_attachments ADD COLUMN checksum VARCHAR(128);