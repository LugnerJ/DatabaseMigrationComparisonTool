DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS category_metadata;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS resource_allocation;
DROP TABLE IF EXISTS department_config;
DROP TABLE IF EXISTS notification_settings;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS guest_reader;

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER guest_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE department_config (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    max_budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_ref INTEGER REFERENCES department_config(dept_id),
    rank_level INTEGER,
    bio TEXT
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    title VARCHAR(500),
    target_date TIMESTAMP,
    status_code VARCHAR(20),
    progress_percentage INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_ref INTEGER REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    priority_level INTEGER,
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    deadline TIMESTAMP
);

CREATE TABLE team_members (
    member_id INTEGER PRIMARY KEY,
    user_ref INTEGER REFERENCES user_profiles(user_id),
    team_name VARCHAR(100),
    role_desc VARCHAR(200),
    join_date DATE
);

CREATE TABLE category_metadata (
    category_id INTEGER PRIMARY KEY,
    name VARCHAR(255),
    tags TEXT,
    version_num INTEGER,
    last_updated TIMESTAMP
);

CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    entity_name VARCHAR(100),
    action_type VARCHAR(50),
    performed_by VARCHAR(100),
    timestamp_val TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE resource_allocation (
    alloc_id INTEGER PRIMARY KEY,
    resource_name VARCHAR(255),
    allocated_amount INTEGER,
    duration_days INTEGER,
    cost_per_day NUMERIC(12, 2)
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    severity_level VARCHAR(20),
    log_message TEXT,
    source_module VARCHAR(100),
    created_at TIMESTAMP
);

CREATE TABLE notification_settings (
    setting_id INTEGER PRIMARY KEY,
    user_ref INTEGER REFERENCES user_profiles(user_id),
    email_enabled BOOLEAN,
    sms_enabled BOOLEAN,
    push_enabled BOOLEAN
);

ALTER TABLE department_config ADD COLUMN region_code VARCHAR(10);
ALTER TABLE department_config ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN last_login TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN access_token VARCHAR(512);
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE team_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE team_members ADD COLUMN reporting_line VARCHAR(255);
ALTER TABLE resource_allocation ADD COLUMN provider_id INTEGER;
ALTER TABLE resource_allocation ADD COLUMN contract_ref VARCHAR(100);

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE department_config TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_milestones TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE team_members TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE category_metadata TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_trails TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE resource_allocation TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE system_logs TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE notification_settings TO service_admin;

GRANT SELECT ON TABLE department_config TO guest_reader;
GRANT SELECT ON TABLE user_profiles TO guest_reader;
GRANT SELECT ON TABLE project_milestones TO guest_reader;
GRANT SELECT ON TABLE project_tasks TO guest_reader;
GRANT SELECT ON TABLE team_members TO guest_reader;
GRANT SELECT ON TABLE category_metadata TO guest_reader;
GRANT SELECT ON TABLE resource_allocation TO guest_reader;
GRANT SELECT ON TABLE notification_settings TO guest_reader;

INSERT INTO department_config (dept_id, dept_name, max_budget, region_code, manager_name) VALUES (1, 'Engineering', 5000000.00, 'US-EAST', 'Alice Smith');
INSERT INTO department_config (dept_id, dept_name, max_budget, region_code, manager_name) VALUES (2, 'Operations', 3000000.00, 'EU-WEST', 'Bob Jones');
INSERT INTO department_config (dept_id, dept_name, max_budget, region_code, manager_name) VALUES (3, 'HR', 1000000.00, 'APAC', 'Charlie Brown');
INSERT INTO department_config (dept_id, dept_name, max_budget, region_code, manager_name) VALUES (4, 'Sales', 2000000.00, 'US-WEST', 'Diana Prince');
INSERT INTO department_config (dept_id, dept_name, max_budget, region_code, manager_name) VALUES (5, 'Marketing', 1500000.00, 'LATAM', 'Evan Wright');

INSERT INTO user_profiles (user_id, username, email, dept_ref, rank_level, bio) VALUES (101, 'asmith', 'asmith@corp.com', 1, 10, 'Lead Engineer');
INSERT INTO user_profiles (user_id, username, email, dept_ref, rank_level, bio) VALUES (102, 'bjones', 'bjones@corp.com', 2, 8, 'Ops Manager');
INSERT INTO user_profiles (user_id, username, email, dept_ref, rank_level, bio) VALUES (103, 'cbrown', 'cbrown@corp.com', 3, 7, 'HR Generalist');
INSERT INTO user_profiles (user_id, username, email, dept_ref, rank_level, bio) VALUES (104, 'dprince', 'dprince@corp.com', 4, 9, 'Sales Director');
INSERT INTO user_profiles (user_id, username, email, dept_ref, rank_level, bio) VALUES (105, 'ewright', 'ewright@corp.com', 5, 6, 'Marketing Lead');

INSERT INTO project_milestones (milestone_id, title, target_date, status_code, progress_percentage) VALUES (1, 'Database Migration', '2025-01-01 00:00:00', 'IN_PROGRESS', 50);
INSERT INTO project_milestones (milestone_id, title, target_date, status_code, progress_percentage) VALUES (2, 'Security Audit', '2025-02-01 00:00:00', 'PENDING', 0);
INSERT INTO project_milestones (milestone_id, title, target_date, status_code, progress_percentage) VALUES (3, 'Feature Release', '2025-03-01 00:00:00', 'NOT_STARTED', 0);

INSERT INTO project_tasks (task_id, project_ref, task_description, priority_level, assigned_to, deadline, is_urgent, estimated_hours) VALUES (1001, 1, 'Setup Tables', 1, 101, '2024-12-20 12:00:00', TRUE, 10.5);
INSERT INTO project_tasks (task_id, project_ref, task_description, priority_level, assigned_to, deadline, is_urgent, estimated_hours) VALUES (1002, 1, 'Permissions Cleanup', 2, 102, '2024-12-25 12:00:00', FALSE, 5.0);
INSERT INTO project_tasks (task_id, project_ref, task_description, priority_level, assigned_to, deadline, is_urgent, estimated_hours) VALUES (1003, 2, 'Firewall Rules', 1, 103, '2025-01-15 17:00:00', TRUE, 20.0);
INSERT INTO project_tasks (task_id, project_ref, task_description, priority_level, assigned_to, deadline, is_urgent, estimated_hours) VALUES (1004, 3, 'Marketing Copy', 3, 105, '2025-02-20 09:00:00', FALSE, 8.25);
INSERT INTO project_tasks (task_id, project_ref, task_description, priority_level, assigned_to, deadline, is_urgent, estimated_hours) VALUES (1005, 3, 'A/B Testing', 2, 104, '2025-02-25 15:00:00', FALSE, 12.0);

INSERT INTO team_members (member_id, user_ref, team_name, role_desc, join_date, security_clearance, reporting_line) VALUES (1, 101, 'Core Eng', 'Architect', '2020-01-01', 'LEVEL-3', 'CTO');
INSERT INTO team_members (member_id, user_ref, team_name, role_desc, join_date, security_clearance, reporting_line) VALUES (2, 102, 'Operations', 'DevOps', '2021-06-15', 'LEVEL-2', 'COO');
INSERT INTO team_members (member_id, user_ref, team_name, role_desc, join_date, security_clearance, reporting_line) VALUES (3, 103, 'HR', 'Admin', '2022-03-10', 'LEVEL-1', 'CHRO');
INSERT INTO team_members (member_id, user_ref, team_name, role_desc, join_date, security_clearance, reporting_line) VALUES (4, 104, 'Sales', 'Manager', '2019-09-20', 'LEVEL-2', 'VP Sales');
INSERT INTO team_members (member_id, user_ref, team_name, role_desc, join_date, security_clearance, reporting_line) VALUES (5, 105, 'Marketing', 'Creative', '2023-01-05', 'LEVEL-1', 'CMO');

INSERT INTO resource_allocation (alloc_id, resource_name, allocated_amount, duration_days, cost_per_day, provider_id, contract_ref) VALUES (10, 'Cloud Cluster', 100, 365, 50.00, 5001, 'AWS-2024');
INSERT INTO resource_allocation (alloc_id, resource_name, allocated_amount, duration_days, cost_per_day, provider_id, contract_ref) VALUES (11, 'Dev Machines', 50, 730, 25.00, 5002, 'HP-2024');
INSERT INTO resource_allocation (alloc_id, resource_name, allocated_amount, duration_days, cost_per_day, provider_id, contract_ref) VALUES (12, 'Office Supplies', 1000, 30, 5.00, 5003, 'OFF-2024');
INSERT INTO resource_allocation (alloc_id, resource_name, allocated_amount, duration_days, cost_per_day, provider_id, contract_ref) VALUES (13, 'SaaS Tools', 200, 365, 10.00, 5004, 'SAS-2024');
INSERT INTO resource_allocation (alloc_id, resource_name, allocated_amount, duration_days, cost_per_day, provider_id, contract_ref) VALUES (14, 'Travel Budget', 5000, 365, 100.00, 5005, 'TRV-2024');

INSERT INTO notification_settings (setting_id, user_ref, email_enabled, sms_enabled, push_enabled) VALUES (1, 101, TRUE, TRUE, TRUE);
INSERT INTO notification_settings (setting_id, user_ref, email_enabled, sms_enabled, push_enabled) VALUES (2, 102, TRUE, FALSE, TRUE);
INSERT INTO notification_settings (setting_id, user_ref, email_enabled, sms_enabled, push_enabled) VALUES (3, 103, TRUE, FALSE, FALSE);
INSERT INTO notification_settings (setting_id, user_ref, email_enabled, sms_enabled, push_enabled) VALUES (4, 104, FALSE, TRUE, TRUE);
INSERT INTO notification_settings (setting_id, user_ref, email_enabled, sms_enabled, push_enabled) VALUES (5, 105, TRUE, TRUE, FALSE);

INSERT INTO system_logs (severity_level, log_message, source_module, created_at) VALUES ('INFO', 'User login success', 'AUTH', CURRENT_TIMESTAMP);
INSERT INTO system_logs (severity_level, log_message, source_module, created_at) VALUES ('WARN', 'High memory usage', 'MONITOR', CURRENT_TIMESTAMP);
INSERT INTO system_logs (severity_level, log_message, source_module, created_at) VALUES ('ERROR', 'Database connection failed', 'DB', CURRENT_TIMESTAMP);
INSERT INTO system_logs (severity_level, log_message, source_module, created_at) VALUES ('INFO', 'Migration script execution finished', 'DB', CURRENT_TIMESTAMP);
INSERT INTO system_logs (severity_level, log_message, source_module, created_at) VALUES ('INFO', 'Task updated', 'PROJECTS', CURRENT_TIMESTAMP);
INSERT INTO system_logs (severity_level, log_message, source_module, created_at) VALUES ('DEBUG', 'Configuration loaded', 'INIT', CURRENT_TIMESTAMP);
INSERT INTO system_logs (severity_level, log_message, source_module, created_at) VALUES ('INFO', 'Batch sync completed', 'SYNC', CURRENT_TIMESTAMP);
INSERT INTO system_logs (severity_level, log_message, source_module, created_at) VALUES ('WARN', 'Disk space threshold reached', 'OS', CURRENT_TIMESTAMP);
INSERT INTO system_logs (severity_level, log_message, source_module, created_at) VALUES ('ERROR', 'Timeout on external API', 'API', CURRENT_TIMESTAMP);
INSERT INTO system_logs (severity_level, log_message, source_module, created_at) VALUES ('INFO', 'Audit log rotation finished', 'SEC', CURRENT_TIMESTAMP);

INSERT INTO audit_trails (entity_name, action_type, performed_by, timestamp_val) VALUES ('USER_PROFILES', 'UPDATE', 'system_admin', CURRENT_TIMESTAMP);
INSERT INTO audit_trails (entity_name, action_type, performed_by, timestamp_val) VALUES ('PROJECT_TASKS', 'INSERT', 'asmith', CURRENT_TIMESTAMP);
INSERT INTO audit_trails (entity_name, action_type, performed_by, timestamp_val) VALUES ('RESOURCE_ALLOCATION', 'UPDATE', 'bjones', CURRENT_TIMESTAMP);
INSERT INTO audit_trails (entity_name, action_type, performed_by, timestamp_val) VALUES ('NOTIFICATION_SETTINGS', 'UPDATE', 'cbrown', CURRENT_TIMESTAMP);
INSERT INTO audit_trails (entity_name, action_type, performed_by, timestamp_val) VALUES ('DEPARTMENT_CONFIG', 'UPDATE', 'dprince', CURRENT_TIMESTAMP);

INSERT INTO category_metadata (category_id, name, tags, version_num, last_updated) VALUES (1, 'General', 'default,system', 1, CURRENT_TIMESTAMP);
INSERT INTO category_metadata (category_id, name, tags, version_num, last_updated) VALUES (2, 'Priority', 'urgent,high', 1, CURRENT_TIMESTAMP);
INSERT INTO category_metadata (category_id, name, tags, version_num, last_updated) VALUES (3, 'Review', 'pending,audit', 1, CURRENT_TIMESTAMP);
INSERT INTO category_metadata (category_id, name, tags, version_num, last_updated) VALUES (4, 'Internal', 'private,secret', 1, CURRENT_TIMESTAMP);
INSERT INTO category_metadata (category_id, name, tags, version_num, last_updated) VALUES (5, 'Public', 'open,web', 1, CURRENT_TIMESTAMP);