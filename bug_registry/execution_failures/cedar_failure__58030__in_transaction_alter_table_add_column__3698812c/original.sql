DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS alice_admin;
DROP USER IF EXISTS bob_dev;

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER alice_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO alice_admin;
GRANT developer_role TO bob_dev;

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(50),
    rank_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority_score INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    completed_percentage INTEGER DEFAULT 0
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users_profiles(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_description TEXT,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_role;

GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

INSERT INTO users_profiles (username, email, department, rank_level) VALUES ('admin_user', 'admin@corp.com', 'IT', 10);
INSERT INTO projects (name, budget, status, priority_score) VALUES ('Alpha Migration', 50000.00, 'active', 9);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'Setup Database', 20);
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Lead Architect');

ALTER TABLE projects ADD COLUMN last_modified_by INTEGER;
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE projects ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity_level INTEGER;
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN remote_work_authorized BOOLEAN;

INSERT INTO users_profiles (username, email, department, rank_level, secondary_email, office_location) VALUES ('tester_one', 'test1@corp.com', 'QA', 2, 'backup1@corp.com', 'NY');
INSERT INTO users_profiles (username, email, department, rank_level, secondary_email, office_location) VALUES ('dev_one', 'dev1@corp.com', 'DEV', 3, 'backup2@corp.com', 'SF');
INSERT INTO projects (name, budget, status, priority_score, deployment_env) VALUES ('Beta Platform', 75000.00, 'in-progress', 7, 'prod');
INSERT INTO tasks (project_id, title, estimated_hours, severity_level, is_flagged) VALUES (2, 'API Endpoint creation', 40, 3, FALSE);
INSERT INTO tasks (project_id, title, estimated_hours, severity_level, is_flagged) VALUES (2, 'Unit Test Coverage', 15, 2, TRUE);
INSERT INTO task_comments (task_id, author_id, comment_text, is_internal) VALUES (1, 2, 'Initial commit done', FALSE);
INSERT INTO task_comments (task_id, author_id, comment_text, is_internal) VALUES (2, 3, 'Coverage is low', TRUE);
INSERT INTO project_assignments (project_id, user_id, role_description, allocation_percentage) VALUES (2, 3, 'Backend Developer', 100);
INSERT INTO project_assignments (project_id, user_id, role_description, allocation_percentage) VALUES (2, 2, 'QA Lead', 50);

ALTER TABLE projects ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users_profiles ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN audit_notes TEXT;
ALTER TABLE tasks ADD COLUMN audit_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN audit_notes TEXT;
ALTER TABLE users_profiles ADD COLUMN bio_data TEXT;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE tasks ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(10);
ALTER TABLE tasks ADD COLUMN visibility_mode VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN visibility_mode VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN theme_preference VARCHAR(20);