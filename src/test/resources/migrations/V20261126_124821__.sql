DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS organization_units;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE organization_units (
    unit_id INTEGER PRIMARY KEY,
    unit_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    region_code VARCHAR(10)
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    unit_id INTEGER REFERENCES organization_units(unit_id),
    bio_text TEXT,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    account_status VARCHAR(50)
);

CREATE TABLE project_metadata (
    project_id SERIAL PRIMARY KEY,
    project_title VARCHAR(500) NOT NULL,
    budget_allocated DECIMAL(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE user_projects (
    assignment_id SERIAL PRIMARY KEY,
    profile_id INTEGER REFERENCES user_profiles(profile_id),
    project_id INTEGER REFERENCES project_metadata(project_id),
    role_description VARCHAR(200),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_metadata(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    completed_status BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP
);

CREATE TABLE system_logs (
    log_id BIGSERIAL PRIMARY KEY,
    event_name VARCHAR(100),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_name VARCHAR(100),
    log_details TEXT,
    severity_rank INTEGER,
    execution_context VARCHAR(255)
);

CREATE ROLE analyst_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON organization_units TO analyst_role;
GRANT SELECT ON user_profiles TO analyst_role;
GRANT SELECT ON project_metadata TO analyst_role;
GRANT SELECT ON user_projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT, INSERT ON system_logs TO analyst_role;

GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON project_metadata TO developer_role;
GRANT SELECT ON user_projects TO developer_role;
GRANT SELECT, INSERT ON system_logs TO developer_role;

GRANT analyst_role TO app_user;
GRANT developer_role TO app_user;

ALTER TABLE system_logs ADD COLUMN system_node_id VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN transaction_id BIGINT;
ALTER TABLE system_logs ADD COLUMN error_code INTEGER;
ALTER TABLE system_logs ADD COLUMN retry_count INTEGER;
ALTER TABLE system_logs ADD COLUMN application_version VARCHAR(20);
ALTER TABLE system_logs ADD COLUMN server_ip VARCHAR(45);
ALTER TABLE system_logs ADD COLUMN payload_hash VARCHAR(128);

ALTER TABLE project_tasks ADD COLUMN priority_weight REAL;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN deadline_timestamp TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_to_user VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;

ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN department_code VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN manager_username VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN theme_preference VARCHAR(20);

ALTER TABLE project_metadata ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE project_metadata ADD COLUMN contract_number VARCHAR(100);
ALTER TABLE project_metadata ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_metadata ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_metadata ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_metadata ADD COLUMN review_cycle_days INTEGER;

INSERT INTO organization_units (unit_id, unit_name, region_code) VALUES (1, 'Engineering', 'US-WEST');
INSERT INTO organization_units (unit_id, unit_name, region_code) VALUES (2, 'Operations', 'EU-CENTRAL');
INSERT INTO organization_units (unit_id, unit_name, region_code) VALUES (3, 'Finance', 'APAC');
INSERT INTO organization_units (unit_id, unit_name, region_code) VALUES (4, 'Security', 'GLOBAL');
INSERT INTO organization_units (unit_id, unit_name, region_code) VALUES (5, 'HR', 'US-EAST');
INSERT INTO user_profiles (username, email, unit_id, account_status) VALUES ('admin', 'admin@example.com', 1, 'ACTIVE');
INSERT INTO user_profiles (username, email, unit_id, account_status) VALUES ('dev_user', 'dev@example.com', 1, 'ACTIVE');
INSERT INTO user_profiles (username, email, unit_id, account_status) VALUES ('analyst_user', 'ana@example.com', 3, 'ACTIVE');
INSERT INTO project_metadata (project_title, budget_allocated) VALUES ('Infrastructure Overhaul', 500000.00);
INSERT INTO project_metadata (project_title, budget_allocated) VALUES ('Compliance Auditing', 250000.00);
INSERT INTO project_metadata (project_title, budget_allocated) VALUES ('Legacy Migration', 150000.00);
INSERT INTO project_metadata (project_title, budget_allocated) VALUES ('Security Patching', 75000.00);
INSERT INTO project_metadata (project_title, budget_allocated) VALUES ('Cloud Integration', 1000000.00);
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (1, 'Initial Server Setup', 40);
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (1, 'Database Migration', 120);
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (2, 'Access Log Audit', 80);
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (3, 'Data Extraction', 200);
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (4, 'Patch Deployment', 30);
INSERT INTO system_logs (event_name, actor_name, log_details, severity_rank) VALUES ('STARTUP', 'system', 'Main service started', 1);
INSERT INTO system_logs (event_name, actor_name, log_details, severity_rank) VALUES ('AUTH', 'admin', 'Login successful', 1);
INSERT INTO system_logs (event_name, actor_name, log_details, severity_rank) VALUES ('DB_COMMIT', 'dev_user', 'Schema update applied', 2);
INSERT INTO system_logs (event_name, actor_name, log_details, severity_rank) VALUES ('FILE_IO', 'system', 'Config file read', 1);
INSERT INTO system_logs (event_name, actor_name, log_details, severity_rank) VALUES ('ERROR', 'admin', 'Failed connection test', 3)