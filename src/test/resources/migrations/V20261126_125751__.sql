DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_metadata;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user_app;
DROP USER IF EXISTS read_only_analyst;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    department VARCHAR(100),
    office_location VARCHAR(100),
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP WITH TIME ZONE,
    priority VARCHAR(20) DEFAULT 'medium'
);
CREATE TABLE task_metadata (
    metadata_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES tasks(task_id),
    key_name VARCHAR(100) NOT NULL,
    key_value TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_user_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_analyst;
INSERT INTO users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO projects (project_name, budget, status) VALUES ('Initial Infrastructure', 50000.00, 'active');
INSERT INTO tasks (project_id, title) VALUES (1, 'Setup Database');
INSERT INTO task_metadata (task_id, key_name, key_value) VALUES (1, 'environment', 'production');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initialization process started');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name, department) VALUES (2, 'John', 'Doe', 'Engineering');
INSERT INTO tasks (project_id, title, assigned_to) VALUES (1, 'Configure Networking', 2);
INSERT INTO task_metadata (task_id, key_name, key_value) VALUES (2, 'vlan', '100');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Networking configuration pending review');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO projects (project_name, budget, status) VALUES ('Cloud Migration', 120000.00, 'pending');
INSERT INTO tasks (project_id, title) VALUES (2, 'Define Cloud Topology');
INSERT INTO task_metadata (task_id, key_name, key_value) VALUES (3, 'provider', 'aws');
INSERT INTO task_metadata (task_id, key_name, key_value) VALUES (3, 'region', 'us-east-1');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Selecting regions for cloud deployment');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (2, 1, 'Lead Architect');
INSERT INTO users (username, email) VALUES ('qa_user', 'qa@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name, department) VALUES (3, 'Jane', 'Smith', 'QA');
INSERT INTO tasks (project_id, title, assigned_to) VALUES (2, 'Stress Test', 3);
INSERT INTO task_metadata (task_id, key_name, key_value) VALUES (4, 'tools', 'jmeter');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 3, 'Preparing test scripts');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (2, 3, 'Tester');
INSERT INTO tasks (project_id, title) VALUES (1, 'Final Documentation');
INSERT INTO task_metadata (task_id, key_name, key_value) VALUES (5, 'format', 'pdf');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 1, 'Writing final reports');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 1, 'Documentation Specialist');
INSERT INTO projects (project_name, budget, status) VALUES ('Security Audit', 30000.00, 'planned');
INSERT INTO tasks (project_id, title) VALUES (3, 'Vulnerability Scanning');
INSERT INTO task_metadata (task_id, key_name, key_value) VALUES (6, 'scanner', 'nessus');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (6, 1, 'Preparing for audit');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (3, 1, 'Security Officer');
INSERT INTO tasks (project_id, title) VALUES (3, 'Compliance Check');
INSERT INTO task_metadata (task_id, key_name, key_value) VALUES (7, 'standard', 'soc2');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (7, 3, 'Aligning with compliance standards');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (3, 3, 'Compliance Analyst');
INSERT INTO tasks (project_id, title) VALUES (1, 'Cleanup');
INSERT INTO task_metadata (task_id, key_name, key_value) VALUES (8, 'action', 'delete_temp');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (8, 2, 'Cleaning up temporary directories');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 2, 'DevOps');
INSERT INTO tasks (project_id, title) VALUES (2, 'Backup Migration');
INSERT INTO task_metadata (task_id, key_name, key_value) VALUES (9, 'method', 'snapshot');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (9, 2, 'Snapshot created');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (2, 2, 'System Engineer');
INSERT INTO tasks (project_id, title) VALUES (2, 'Data Sync');
INSERT INTO task_metadata (task_id, key_name, key_value) VALUES (10, 'frequency', 'daily');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (10, 2, 'Daily sync scheduled');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (2, 2, 'System Engineer');
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE task_metadata ADD COLUMN data_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES users(user_id);
ALTER TABLE tasks ADD COLUMN created_by INTEGER REFERENCES users(user_id);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN linked_in_url TEXT;