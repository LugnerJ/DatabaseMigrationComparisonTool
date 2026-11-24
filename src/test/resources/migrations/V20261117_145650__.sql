DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS system_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS organization_units;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS user_credentials;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organization_units (
    unit_id INTEGER PRIMARY KEY,
    unit_name VARCHAR(255) NOT NULL,
    unit_code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE NOT NULL,
    unit_id INTEGER REFERENCES organization_units(unit_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_categories (
    category_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    priority_level INTEGER DEFAULT 0
);

CREATE TABLE project_metadata (
    project_id INTEGER PRIMARY KEY,
    category_id INTEGER REFERENCES project_categories(category_id),
    title VARCHAR(500) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES project_metadata(project_id),
    name VARCHAR(255),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE system_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES project_metadata(project_id),
    assigned_user_id INTEGER REFERENCES user_profiles(user_id),
    summary TEXT,
    severity VARCHAR(20),
    status VARCHAR(20) DEFAULT 'OPEN'
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES system_tasks(task_id),
    author_user_id INTEGER REFERENCES user_profiles(user_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES project_metadata(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_name VARCHAR(100),
    assigned_at DATE DEFAULT CURRENT_DATE
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    event_type VARCHAR(50),
    user_id INTEGER,
    details TEXT
);

CREATE TABLE user_credentials (
    credential_id INTEGER PRIMARY KEY,
    user_id INTEGER REFERENCES user_profiles(user_id),
    password_hash VARCHAR(512),
    last_login TIMESTAMP,
    failed_attempts INTEGER DEFAULT 0
);

GRANT SELECT, INSERT, UPDATE ON organization_units TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_categories TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_metadata TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO app_user;
GRANT SELECT, INSERT, UPDATE ON system_tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;
GRANT SELECT, INSERT ON system_logs TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;

ALTER TABLE project_metadata ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS phone_number VARCHAR(30);
ALTER TABLE system_tasks ADD COLUMN IF NOT EXISTS deadline TIMESTAMP;
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS weight_factor INTEGER DEFAULT 1;
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS severity_level VARCHAR(20);
ALTER TABLE project_categories ADD COLUMN IF NOT EXISTS owner_group_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS approval_status VARCHAR(20) DEFAULT 'PENDING';
ALTER TABLE user_credentials ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE organization_units ADD COLUMN IF NOT EXISTS regional_office_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_internal BOOLEAN DEFAULT TRUE;

INSERT INTO organization_units (unit_id, unit_name, unit_code) VALUES (1, 'Engineering', 'ENG');
INSERT INTO organization_units (unit_id, unit_name, unit_code) VALUES (2, 'Marketing', 'MKT');
INSERT INTO user_profiles (user_id, first_name, last_name, email, unit_id) VALUES (101, 'John', 'Doe', 'john.doe@org.com', 1);
INSERT INTO project_categories (category_id, name, description) VALUES (1, 'Development', 'Software projects');
INSERT INTO project_metadata (project_id, category_id, title, budget) VALUES (500, 1, 'Core Platform Upgrade', 50000.00);
INSERT INTO system_tasks (task_id, project_id, assigned_user_id, summary) VALUES (9001, 500, 101, 'Database optimization');
INSERT INTO system_logs (event_type, user_id, details, severity_level) VALUES ('LOGIN', 101, 'User logged in from internal network', 'INFO');
INSERT INTO project_assignments (assignment_id, project_id, user_id, role_name) VALUES (1, 500, 101, 'Lead Developer');
INSERT INTO project_milestones (milestone_id, project_id, name, due_date) VALUES (10, 500, 'Phase 1', '2024-12-31 23:59:59');
INSERT INTO task_comments (comment_id, task_id, author_user_id, comment_body) VALUES (1, 9001, 101, 'Initial analysis complete.');
INSERT INTO user_credentials (credential_id, user_id, password_hash) VALUES (1, 101, 'hashed_val_placeholder');