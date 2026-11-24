DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_readonly;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    bio TEXT,
    profile_picture_url VARCHAR(1024),
    account_status VARCHAR(50) DEFAULT 'verified'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(50) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(500),
    details TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority VARCHAR(20)
);

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_admin;

GRANT SELECT ON users TO app_user_readonly;
GRANT SELECT ON projects TO app_user_readonly;
GRANT SELECT ON project_members TO app_user_readonly;
GRANT SELECT ON project_tasks TO app_user_readonly;

INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@company.com', 'System Administrator account');
INSERT INTO projects (owner_id, title, budget, project_code) VALUES (1, 'Alpha Project', 50000.00, 'AP-001');

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority) VALUES (1, 1, 'Initialize Database', 'Setup the schema for the new migration structure', 'High');
INSERT INTO project_tasks (project_id, assigned_to, title, details, priority) VALUES (1, 1, 'User Authentication', 'Implement login flow', 'High');
INSERT INTO project_tasks (project_id, assigned_to, title, details, priority) VALUES (1, 1, 'Deployment', 'Deploy to production environment', 'Medium');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN zip_code VARCHAR(20);

ALTER TABLE projects ADD COLUMN status VARCHAR(50) DEFAULT 'planning';
ALTER TABLE projects ADD COLUMN category VARCHAR(100);

ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;

INSERT INTO users (username, email, bio) VALUES ('guest_user', 'guest@example.com', 'Temporary visitor account');
INSERT INTO projects (owner_id, title, budget, project_code) VALUES (2, 'Beta Project', 15000.00, 'BP-002');

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority) VALUES (2, 2, 'Design Phase', 'Gather requirements from stakeholders', 'Low');

ALTER TABLE users ALTER COLUMN bio SET DEFAULT 'No bio provided';
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 'Normal';

INSERT INTO users (username, email) VALUES ('temp_worker', 'temp@contractor.com');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Developer');

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(50),
    user_context VARCHAR(100)
);

INSERT INTO audit_logs (event_type, affected_table, user_context) VALUES ('LOGIN', 'users', 'admin_user');
INSERT INTO audit_logs (event_type, affected_table, user_context) VALUES ('INSERT', 'projects', 'admin_user');
INSERT INTO audit_logs (event_type, affected_table, user_context) VALUES ('UPDATE', 'project_tasks', 'admin_user');

ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN message TEXT;

UPDATE users SET account_status = 'active' WHERE username = 'admin_user';
UPDATE projects SET status = 'in-progress' WHERE project_code = 'AP-001';
UPDATE project_tasks SET is_completed = TRUE WHERE title = 'Initialize Database';

INSERT INTO users (username, email) VALUES ('service_bot', 'bot@service.internal');
INSERT INTO projects (owner_id, title, project_code) VALUES (4, 'System Cleanup', 'SC-003');

INSERT INTO project_members (project_id, user_id, role) VALUES (3, 4, 'Service');
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Log Rotation', 'Medium');

GRANT ALL PRIVILEGES ON audit_logs TO app_user_admin;
GRANT SELECT ON audit_logs TO app_user_readonly;

ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);

ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;

ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER DEFAULT 1;

INSERT INTO users (username, email) VALUES ('external_auditor', 'auditor@external.org');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 5, 'Observer');

INSERT INTO audit_logs (event_type, affected_table, user_context, severity_level) VALUES ('AUDIT', 'all', 'external_auditor', 'INFO');

INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Security Review', 'Critical', 40);

UPDATE projects SET status = 'completed' WHERE project_code = 'AP-001';

ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);

ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;

INSERT INTO users (username, email) VALUES ('manager_one', 'manager1@corp.com');
INSERT INTO projects (owner_id, title, project_code) VALUES (6, 'Manager Dashboard', 'MD-004');

ALTER TABLE projects ALTER COLUMN is_public SET DEFAULT TRUE;

INSERT INTO audit_logs (event_type, affected_table, user_context) VALUES ('GRANT', 'projects', 'system');

SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM audit_logs;