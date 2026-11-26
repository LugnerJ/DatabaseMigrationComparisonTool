DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP USER IF EXISTS app_service_user;
DROP USER IF EXISTS report_viewer;

CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hashed_password TEXT NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    created_by INTEGER REFERENCES users_auth(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    role VARCHAR(50) DEFAULT 'contributor',
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    assigned_by INTEGER REFERENCES users_auth(user_id),
    assignment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users_auth TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO app_service_user;

GRANT SELECT ON TABLE users_auth TO report_viewer;
GRANT SELECT ON TABLE projects TO report_viewer;
GRANT SELECT ON TABLE project_members TO report_viewer;
GRANT SELECT ON TABLE project_tasks TO report_viewer;
GRANT SELECT ON TABLE task_comments TO report_viewer;
GRANT SELECT ON TABLE project_assignments TO report_viewer;

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN priority_rank INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN owner_department VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN audit_log_ref UUID;

ALTER TABLE users_auth ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users_auth ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users_auth ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE users_auth ADD COLUMN session_timeout_minutes INTEGER DEFAULT 30;

ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;

ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE task_comments ADD COLUMN attachments_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN privacy_level INTEGER DEFAULT 1;

ALTER TABLE project_assignments ADD COLUMN skill_level_required INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_allocated NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN supervisor_comment TEXT;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);

ALTER TABLE project_members ADD COLUMN joined_via_invite BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN vacation_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE project_members ADD COLUMN last_active_on_project TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN monthly_contribution_quota INTEGER;

INSERT INTO users_auth (username, email, hashed_password) VALUES ('admin_user', 'admin@corp.internal', 'iAmAHighlySecure!Password!1');
INSERT INTO projects (project_name, start_date, created_by) VALUES ('Infrastructure Upgrade', '2024-01-01', 1);
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Initialize Database Environment');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial setup complete');
INSERT INTO project_assignments (task_id, user_id) VALUES (1, 1);
INSERT INTO project_members (project_id, user_id) VALUES (1, 1);

INSERT INTO users_auth (username, email, hashed_password) VALUES ('dev_user', 'dev@corp.internal', 'iAmAHighlySecure!Password!1');
INSERT INTO users_auth (username, email, hashed_password) VALUES ('manager_user', 'mgr@corp.internal', 'iAmAHighlySecure!Password!1');
INSERT INTO users_auth (username, email, hashed_password) VALUES ('audit_user', 'audit@corp.internal', 'iAmAHighlySecure!Password!1');
INSERT INTO users_auth (username, email, hashed_password) VALUES ('guest_user', 'guest@corp.internal', 'iAmAHighlySecure!Password!1');

INSERT INTO projects (project_name, start_date, created_by) VALUES ('Cloud Migration', '2024-06-01', 1);
INSERT INTO projects (project_name, start_date, created_by) VALUES ('Security Audit', '2024-07-01', 1);
INSERT INTO projects (project_name, start_date, created_by) VALUES ('User Portal Redesign', '2024-08-01', 1);

INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Define Cloud Topology', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Provision VPC', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Penetration Testing', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (4, 'Wireframe Mockups', 1);

INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Lead Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Project Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 4, 'Compliance Officer');

UPDATE users_auth SET is_active = TRUE WHERE username = 'admin_user';
UPDATE projects SET budget = 50000.00 WHERE project_id = 1;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 1;
UPDATE project_tasks SET complexity_score = 10 WHERE task_id = 2;
UPDATE task_comments SET reaction_count = 5 WHERE comment_id = 1;

VACUUM ANALYZE users_auth;
VACUUM ANALYZE projects;
VACUUM ANALYZE project_tasks;
VACUUM ANALYZE project_members;
VACUUM ANALYZE task_comments;
VACUUM ANALYZE project_assignments;