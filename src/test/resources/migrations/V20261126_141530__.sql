DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS editor_role;
DROP ROLE IF EXISTS data_manager;

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITHOUT TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_rank INTEGER,
    deadline TIMESTAMP WITHOUT TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users_system(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_system(user_id),
    assigned_date DATE
);

CREATE ROLE analyst_role;
CREATE ROLE editor_role;
CREATE ROLE data_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON users_system TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON projects TO editor_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO editor_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO editor_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO data_manager;

INSERT INTO users_system (username, email) VALUES ('admin_user', 'admin@corp.internal');
INSERT INTO users_system (username, email) VALUES ('dev_lead', 'lead@corp.internal');
INSERT INTO users_system (username, email) VALUES ('qa_tester', 'tester@corp.internal');
INSERT INTO projects (project_name, budget, status) VALUES ('Alpha Migration', 50000.00, 'active');
INSERT INTO projects (project_name, budget, status) VALUES ('Beta Refactor', 75000.00, 'planning');
INSERT INTO project_tasks (project_id, task_description, priority_rank) VALUES (1, 'Initial Database Schema Setup', 1);
INSERT INTO project_tasks (project_id, task_description, priority_rank) VALUES (1, 'Data Migration Scripts', 2);
INSERT INTO project_tasks (project_id, task_description, priority_rank) VALUES (2, 'API Endpoint Review', 1);

ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN assigned_date DATE;

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Reviewing initial setup.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Migration script version 1 deployed.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'Found documentation gaps.');

UPDATE projects SET priority_label = 'High' WHERE status = 'active';
UPDATE project_tasks SET estimated_hours = 40 WHERE priority_rank = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE priority_rank = 2;
UPDATE users_system SET department = 'IT' WHERE username = 'admin_user';
UPDATE users_system SET department = 'DevOps' WHERE username = 'dev_lead';
UPDATE users_system SET department = 'QA' WHERE username = 'qa_tester';

CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_priority ON project_tasks(priority_rank);
CREATE INDEX idx_comment_author ON task_comments(author_id);
CREATE INDEX idx_user_department ON users_system(department);

INSERT INTO project_members (project_id, user_id, role_level) VALUES (1, 1, 10);
INSERT INTO project_members (project_id, user_id, role_level) VALUES (1, 2, 5);
INSERT INTO project_members (project_id, user_id, role_level) VALUES (2, 3, 5);

UPDATE project_assignments SET assigned_date = CURRENT_DATE WHERE task_id = 1;
UPDATE project_assignments SET assigned_date = CURRENT_DATE WHERE task_id = 2;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    log_message TEXT,
    log_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (log_message) VALUES ('Migration Initialization Complete');
INSERT INTO audit_log (log_message) VALUES ('Users created successfully');
INSERT INTO audit_log (log_message) VALUES ('Project structure defined');
INSERT INTO audit_log (log_message) VALUES ('Permissions granted for analysts');
INSERT INTO audit_log (log_message) VALUES ('Permissions granted for editors');
INSERT INTO audit_log (log_message) VALUES ('Permissions granted for manager');

ALTER TABLE audit_log ADD COLUMN severity_level VARCHAR(20);
UPDATE audit_log SET severity_level = 'INFO';

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Cleanup task initiated.');
INSERT INTO audit_log (log_message) VALUES ('Additional records committed');

CREATE INDEX idx_audit_severity ON audit_log(severity_level);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
UPDATE projects SET region = 'EMEA' WHERE budget > 60000;
UPDATE projects SET region = 'APAC' WHERE budget <= 60000;