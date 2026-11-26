DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    full_name VARCHAR(100),
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(20) DEFAULT 'pending',
    department VARCHAR(50),
    job_title VARCHAR(50),
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    failed_login_attempts INTEGER DEFAULT 0,
    password_hash VARCHAR(255) NOT NULL,
    phone_number VARCHAR(20),
    address TEXT,
    city VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(50),
    notes TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20),
    priority VARCHAR(10),
    manager_id INTEGER REFERENCES users(user_id),
    client_name VARCHAR(100),
    is_internal BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(10) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(100) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    status VARCHAR(20),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_billable BOOLEAN DEFAULT TRUE,
    category VARCHAR(50),
    difficulty_level INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(255)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    assigned_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO users (username, email, password_hash, full_name) VALUES ('admin', 'admin@corp.com', 'hashed_pass_001', 'System Admin');
INSERT INTO projects (project_name, project_code, status) VALUES ('Migration Alpha', 'MIG01', 'active');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Initial Database Schema', 'in_progress');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Migration started successfully');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 1, 'Lead');

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN content SET NOT NULL;

INSERT INTO users (username, email, password_hash, full_name) VALUES ('dev1', 'dev1@corp.com', 'hashed_pass_002', 'Dev User One');
INSERT INTO users (username, email, password_hash, full_name) VALUES ('mgr1', 'mgr1@corp.com', 'hashed_pass_003', 'Mgr User One');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN owner_department VARCHAR(50);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5) DEFAULT 'en';

INSERT INTO projects (project_name, project_code, status) VALUES ('Beta Project', 'BET02', 'planning');
INSERT INTO tasks (project_id, title, status) VALUES (2, 'Design Phase', 'todo');
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 2, 'Starting design docs');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (2, 2, 'Developer');

ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;

INSERT INTO users (username, email, password_hash, full_name) VALUES ('contractor1', 'c1@corp.com', 'hashed_pass_004', 'Contractor One');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 3, 'Contractor');

ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN skill_level VARCHAR(20);

INSERT INTO users (username, email, password_hash, full_name) VALUES ('qa1', 'qa1@corp.com', 'hashed_pass_005', 'QA Specialist');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Integration Tests', 'todo');
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 4, 'Waiting for unit tests');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 4, 'QA');

ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN sprint_number INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);