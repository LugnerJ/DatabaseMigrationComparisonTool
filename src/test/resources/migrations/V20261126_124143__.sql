DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_settings;
DROP TABLE IF EXISTS logs_audit;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS read_only_user;

CREATE TABLE system_settings (
    id INT PRIMARY KEY,
    key VARCHAR(255) NOT NULL,
    value_text VARCHAR(1024),
    value_int INT,
    is_active BOOLEAN DEFAULT TRUE,
    last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    created_by INT REFERENCES users_profiles(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    priority INT DEFAULT 1,
    due_date TIMESTAMP,
    status VARCHAR(20) DEFAULT 'pending',
    assigned_to INT REFERENCES users_profiles(user_id)
);

CREATE TABLE project_memberships (
    membership_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_profiles(user_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE logs_audit (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_id INT,
    details TEXT
);

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON system_settings TO service_admin;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO service_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO service_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_admin;
GRANT SELECT, INSERT, UPDATE ON project_memberships TO service_admin;
GRANT SELECT, INSERT, UPDATE ON logs_audit TO service_admin;

GRANT SELECT ON system_settings TO read_only_user;
GRANT SELECT ON users_profiles TO read_only_user;
GRANT SELECT ON projects TO read_only_user;
GRANT SELECT ON project_tasks TO read_only_user;
GRANT SELECT ON project_memberships TO read_only_user;
GRANT SELECT ON logs_audit TO read_only_user;

INSERT INTO system_settings (id, key, value_text, value_int) VALUES (1, 'maintenance_mode', 'false', 0);
INSERT INTO system_settings (id, key, value_text, value_int) VALUES (2, 'max_connections', '100', 100);
INSERT INTO system_settings (id, key, value_text, value_int) VALUES (3, 'log_retention_days', '30', 30);
INSERT INTO system_settings (id, key, value_text, value_int) VALUES (4, 'smtp_server', 'smtp.example.com', 0);
INSERT INTO system_settings (id, key, value_text, value_int) VALUES (5, 'api_timeout_ms', '5000', 5000);

INSERT INTO users_profiles (username, email, bio) VALUES ('admin_user', 'admin@example.com', 'System Administrator account');
INSERT INTO users_profiles (username, email, bio) VALUES ('dev_user', 'dev@example.com', 'Main Developer account');

INSERT INTO projects (name, description, budget, created_by) VALUES ('Cloud Migration', 'Migrate on-premise to AWS', 50000.00, 1);
INSERT INTO projects (name, description, budget, created_by) VALUES ('Frontend Redesign', 'Update UI components', 25000.00, 2);

INSERT INTO project_tasks (project_id, task_name, priority, status, assigned_to) VALUES (1, 'Setup VPC', 1, 'in_progress', 2);
INSERT INTO project_tasks (project_id, task_name, priority, status, assigned_to) VALUES (1, 'Configure RDS', 2, 'pending', 2);
INSERT INTO project_tasks (project_id, task_name, priority, status, assigned_to) VALUES (2, 'Draft wireframes', 1, 'completed', 1);

INSERT INTO project_memberships (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_memberships (project_id, user_id, role) VALUES (1, 2, 'Contributor');
INSERT INTO project_memberships (project_id, user_id, role) VALUES (2, 1, 'Manager');

INSERT INTO logs_audit (event_type, actor_id, details) VALUES ('USER_CREATE', 1, 'Created user dev_user');
INSERT INTO logs_audit (event_type, actor_id, details) VALUES ('PROJECT_CREATE', 1, 'Created project Cloud Migration');
INSERT INTO logs_audit (event_type, actor_id, details) VALUES ('TASK_CREATE', 2, 'Created task Setup VPC');

ALTER TABLE projects ADD COLUMN version_code INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN preferred_language VARCHAR(5) DEFAULT 'en';
ALTER TABLE users_profiles ADD COLUMN theme VARCHAR(20) DEFAULT 'light';
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT DEFAULT 0;
ALTER TABLE logs_audit ADD COLUMN severity_level VARCHAR(10) DEFAULT 'INFO';
ALTER TABLE logs_audit ADD COLUMN ip_address VARCHAR(45) DEFAULT '0.0.0.0';
ALTER TABLE system_settings ADD COLUMN description_extra TEXT;
ALTER TABLE system_settings ADD COLUMN is_required BOOLEAN DEFAULT FALSE;

UPDATE system_settings SET description_extra = 'Toggle for maintenance';
UPDATE system_settings SET description_extra = 'Max concurrent db connections';
UPDATE system_settings SET description_extra = 'Number of days to store logs';
UPDATE system_settings SET description_extra = 'SMTP relay configuration';
UPDATE system_settings SET description_extra = 'Max wait time for API calls';

UPDATE users_profiles SET theme = 'dark' WHERE username = 'admin_user';
UPDATE projects SET is_archived = TRUE WHERE name = 'Legacy System';
UPDATE project_tasks SET estimated_hours = 20 WHERE task_name = 'Setup VPC';
UPDATE project_tasks SET actual_hours = 5 WHERE task_name = 'Draft wireframes';

ALTER TABLE project_memberships ADD COLUMN access_level INT DEFAULT 1;
ALTER TABLE project_memberships ADD COLUMN notes TEXT;
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 3;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(100);
ALTER TABLE logs_audit ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE system_settings ADD COLUMN category_type VARCHAR(50);
ALTER TABLE system_settings ADD COLUMN access_role VARCHAR(50);
ALTER TABLE projects ADD COLUMN department_id INT;

UPDATE projects SET category = 'IT' WHERE project_id = 1;
UPDATE projects SET category = 'Design' WHERE project_id = 2;
UPDATE system_settings SET category_type = 'SYSTEM' WHERE id = 1;
UPDATE system_settings SET category_type = 'NETWORK' WHERE id = 2;
UPDATE system_settings SET category_type = 'STORAGE' WHERE id = 3;
UPDATE system_settings SET category_type = 'COMM' WHERE id = 4;
UPDATE system_settings SET category_type = 'API' WHERE id = 5;

ALTER TABLE users_profiles ADD COLUMN department VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE logs_audit ADD COLUMN request_id VARCHAR(50);
ALTER TABLE system_settings ADD COLUMN environment VARCHAR(20) DEFAULT 'prod';
ALTER TABLE project_memberships ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE users_profiles ADD COLUMN status_code INT DEFAULT 1;