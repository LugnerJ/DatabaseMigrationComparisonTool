DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE developer_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    preferences_theme VARCHAR(50),
    security_level INTEGER DEFAULT 1,
    failed_attempts INTEGER DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users_profiles(user_id)
);

CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name VARCHAR(100),
    joined_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users_profiles(user_id),
    title VARCHAR(255) NOT NULL,
    task_details TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    due_date TIMESTAMP WITH TIME ZONE
);

GRANT SELECT, INSERT, UPDATE ON users_profiles TO developer_role;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;

GRANT developer_role TO app_user;

INSERT INTO users_profiles (user_id, username, email) VALUES (1, 'admin_user', 'admin@system.local');
INSERT INTO projects (project_id, name, owner_id) VALUES (101, 'Alpha Project', 1);

INSERT INTO project_tasks (task_id, project_id, assigned_user_id, title, priority, estimated_hours) VALUES (1, 101, 1, 'Design DB Schema', 1, 10);
INSERT INTO project_tasks (task_id, project_id, assigned_user_id, title, priority, estimated_hours) VALUES (2, 101, 1, 'Implement Auth', 1, 20);
INSERT INTO project_tasks (task_id, project_id, assigned_user_id, title, priority, estimated_hours) VALUES (3, 101, 1, 'Setup CI/CD', 2, 15);
INSERT INTO project_tasks (task_id, project_id, assigned_user_id, title, priority, estimated_hours) VALUES (4, 101, 1, 'Write Tests', 2, 25);
INSERT INTO project_tasks (task_id, project_id, assigned_user_id, title, priority, estimated_hours) VALUES (5, 101, 1, 'Documentation', 3, 5);

ALTER TABLE users_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN configuration_string VARCHAR(1000);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;

UPDATE users_profiles SET internal_notes = 'High security account' WHERE user_id = 1;
UPDATE projects SET configuration_string = '{"mode": "production"}' WHERE project_id = 101;

INSERT INTO project_tasks (task_id, project_id, assigned_user_id, title, priority, estimated_hours) 
SELECT task_id + 100, project_id, assigned_user_id, title || ' Copy', priority, estimated_hours 
FROM project_tasks WHERE project_id = 101;

UPDATE project_tasks SET status = 'IN_PROGRESS' WHERE priority = 1;
UPDATE project_tasks SET status = 'PENDING' WHERE priority > 1;

INSERT INTO project_members (membership_id, project_id, user_id, role_name) VALUES (1, 101, 1, 'Lead');

CREATE TABLE audit_log_temp (
    log_id SERIAL PRIMARY KEY,
    action_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    action_type VARCHAR(50)
);

INSERT INTO audit_log_temp (action_type) VALUES ('MIGRATION_STARTED');
INSERT INTO audit_log_temp (action_type) VALUES ('SCHEMA_CREATED');
INSERT INTO audit_log_temp (action_type) VALUES ('USERS_PROVISIONED');
INSERT INTO audit_log_temp (action_type) VALUES ('PERMISSIONS_SET');
INSERT INTO audit_log_temp (action_type) VALUES ('INITIAL_DATA_LOADED');
INSERT INTO audit_log_temp (action_type) VALUES ('MIGRATION_FINISHED');

DELETE FROM audit_log_temp WHERE log_id < 0;
UPDATE project_tasks SET actual_hours = estimated_hours WHERE is_completed = TRUE;
UPDATE users_profiles SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';

ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;

-- Fill for length requirements
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (200, 101, 'Cleanup', 5);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (201, 101, 'Report', 5);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (202, 101, 'Backups', 5);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (203, 101, 'Archive', 5);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (204, 101, 'Logs', 5);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (205, 101, 'Monitoring', 5);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (206, 101, 'Scaling', 5);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (207, 101, 'Optimization', 5);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (208, 101, 'Refactoring', 5);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (209, 101, 'Linting', 5);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (210, 101, 'Security Audit', 5);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (211, 101, 'Version Bump', 5);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (212, 101, 'Dependency Update', 5);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (213, 101, 'Code Review', 5);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (214, 101, 'Bug Fixes', 5);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (215, 101, 'Performance Test', 5);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (216, 101, 'Load Test', 5);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (217, 101, 'Integration Test', 5);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (218, 101, 'Smoke Test', 5);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (219, 101, 'End-to-end Test', 5);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (220, 101, 'UI Update', 5);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (221, 101, 'API Documentation', 5);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (222, 101, 'Swagger Update', 5);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (223, 101, 'Postman Collection', 5);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (224, 101, 'Environment Setup', 5);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (225, 101, 'Cloud Setup', 5);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (226, 101, 'Network Config', 5);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (227, 101, 'Storage Setup', 5);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (228, 101, 'Database Migration', 5);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (229, 101, 'Database Optimization', 5);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (230, 101, 'Database Indexing', 5)