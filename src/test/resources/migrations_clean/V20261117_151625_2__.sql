DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    access_level VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    log_message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    severity_level VARCHAR(20)
);

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_logs TO project_manager;

GRANT SELECT ON users TO project_analyst;
GRANT SELECT ON projects TO project_analyst;
GRANT SELECT ON project_members TO project_analyst;
GRANT SELECT ON project_tasks TO project_analyst;
GRANT SELECT ON project_logs TO project_analyst;

ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN department_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN last_modified_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN internal_ref_code VARCHAR(100);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN postal_code VARCHAR(20);

ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN deadline TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;

ALTER TABLE project_logs ADD COLUMN user_id INTEGER;
ALTER TABLE project_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN application_version VARCHAR(20);

INSERT INTO users (username, email, role) VALUES ('admin_user', 'admin@corp.com', 'admin');
INSERT INTO projects (title, description, budget) VALUES ('Cloud Migration', 'Migrating legacy to cloud', 500000.00);
INSERT INTO project_tasks (task_name, priority, status) VALUES ('Initial Assessment', 1, 'In Progress');
INSERT INTO project_logs (log_message, severity_level) VALUES ('System initialization complete', 'INFO');
INSERT INTO project_members (access_level) VALUES ('SUPERVISOR');
INSERT INTO users (username, email, role) VALUES ('dev_user', 'dev@corp.com', 'developer');
INSERT INTO projects (title, description, budget) VALUES ('Data Warehouse', 'New analytics platform', 750000.00);
INSERT INTO project_tasks (task_name, priority, status) VALUES ('Database Schema', 2, 'Pending');
INSERT INTO project_logs (log_message, severity_level) VALUES ('Security patch applied', 'HIGH');
INSERT INTO project_members (access_level) VALUES ('MEMBER');
INSERT INTO users (username, email, role) VALUES ('guest_user', 'guest@corp.com', 'guest');
INSERT INTO projects (title, description, budget) VALUES ('Web Redesign', 'Frontend overhaul', 250000.00);
INSERT INTO project_tasks (task_name, priority, status) VALUES ('Design Mockups', 3, 'Completed');
INSERT INTO project_logs (log_message, severity_level) VALUES ('Storage limit reached', 'WARNING');
INSERT INTO project_members (access_level) VALUES ('READ_ONLY');