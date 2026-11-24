DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS system_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS organizational_units;
DROP TABLE IF EXISTS system_audit_logs;
DROP TABLE IF EXISTS user_credentials;
DROP TABLE IF EXISTS user_profiles;
DROP USER IF EXISTS audit_manager;
DROP USER IF EXISTS project_lead;
CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL,
    department_code VARCHAR(20),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_credentials (
    credential_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    last_login TIMESTAMP,
    failed_attempts INTEGER DEFAULT 0
);
CREATE TABLE organizational_units (
    unit_id SERIAL PRIMARY KEY,
    unit_name VARCHAR(150) NOT NULL,
    parent_unit_id INTEGER,
    region_code VARCHAR(10)
);
CREATE TABLE project_details (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    milestone_name VARCHAR(200) NOT NULL,
    deadline DATE,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE system_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER,
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_user_id INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    comment_text TEXT,
    created_by INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role_description VARCHAR(100)
);
CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    event_type VARCHAR(50),
    target_table VARCHAR(50),
    performed_by VARCHAR(100)
);
CREATE USER audit_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON system_audit_logs TO audit_manager;
GRANT INSERT, UPDATE, SELECT ON project_details TO project_lead;
GRANT INSERT, UPDATE, SELECT ON project_milestones TO project_lead;
GRANT INSERT, UPDATE, SELECT ON system_tasks TO project_lead;
GRANT SELECT ON user_profiles TO project_lead;
INSERT INTO organizational_units (unit_name, region_code) VALUES ('Engineering', 'EMEA');
INSERT INTO organizational_units (unit_name, region_code) VALUES ('Sales', 'NA');
INSERT INTO organizational_units (unit_name, region_code) VALUES ('Human Resources', 'APAC');
INSERT INTO organizational_units (unit_name, region_code) VALUES ('Finance', 'EMEA');
INSERT INTO organizational_units (unit_name, region_code) VALUES ('Operations', 'NA');
INSERT INTO user_profiles (username, email, department_code) VALUES ('admin_user', 'admin@corp.com', 'MGMT');
INSERT INTO user_profiles (username, email, department_code) VALUES ('dev_lead', 'dev@corp.com', 'ENG');
INSERT INTO user_profiles (username, email, department_code) VALUES ('hr_mgr', 'hr@corp.com', 'HR');
INSERT INTO user_profiles (username, email, department_code) VALUES ('fin_lead', 'fin@corp.com', 'FIN');
INSERT INTO user_profiles (username, email, department_code) VALUES ('ops_mgr', 'ops@corp.com', 'OPS');
INSERT INTO project_details (project_name, start_date, budget, status) VALUES ('Cloud Migration', '2024-01-01', 500000.00, 'ACTIVE');
INSERT INTO project_details (project_name, start_date, budget, status) VALUES ('Security Audit', '2024-02-15', 150000.00, 'PLANNING');
INSERT INTO project_details (project_name, start_date, budget, status) VALUES ('Data Warehouse', '2024-03-10', 300000.00, 'ACTIVE');
INSERT INTO project_details (project_name, start_date, budget, status) VALUES ('Legacy Sunset', '2024-04-01', 75000.00, 'INACTIVE');
INSERT INTO project_details (project_name, start_date, budget, status) VALUES ('Mobile App', '2024-05-20', 250000.00, 'PLANNING');
INSERT INTO system_audit_logs (event_type, target_table, performed_by) VALUES ('INSERT', 'project_details', 'admin_user');
INSERT INTO system_audit_logs (event_type, target_table, performed_by) VALUES ('INSERT', 'user_profiles', 'admin_user');
INSERT INTO system_audit_logs (event_type, target_table, performed_by) VALUES ('INSERT', 'organizational_units', 'admin_user');
INSERT INTO system_audit_logs (event_type, target_table, performed_by) VALUES ('UPDATE', 'user_profiles', 'admin_user');
INSERT INTO system_audit_logs (event_type, target_table, performed_by) VALUES ('DELETE', 'task_comments', 'admin_user');
ALTER TABLE project_details ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE system_tasks ADD COLUMN due_date TIMESTAMP;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 1;
ALTER TABLE user_credentials ADD COLUMN password_reset_required BOOLEAN DEFAULT FALSE;
ALTER TABLE organizational_units ADD COLUMN head_of_unit INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE system_audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_details ADD COLUMN owner_id INTEGER;
INSERT INTO project_milestones (project_id, milestone_name, deadline) VALUES (1, 'Initial Setup', '2024-06-01');
INSERT INTO project_milestones (project_id, milestone_name, deadline) VALUES (1, 'Load Testing', '2024-07-01');
INSERT INTO project_milestones (project_id, milestone_name, deadline) VALUES (2, 'Scan Discovery', '2024-08-01');
INSERT INTO project_milestones (project_id, milestone_name, deadline) VALUES (3, 'Schema Mapping', '2024-09-01');
INSERT INTO project_milestones (project_id, milestone_name, deadline) VALUES (5, 'UI Mockups', '2024-10-01');
INSERT INTO system_tasks (milestone_id, task_description, priority) VALUES (1, 'Provision Database', 1);
INSERT INTO system_tasks (milestone_id, task_description, priority) VALUES (1, 'Configure Network', 2);
INSERT INTO system_tasks (milestone_id, task_description, priority) VALUES (2, 'Benchmark Query', 1);
INSERT INTO system_tasks (milestone_id, task_description, priority) VALUES (3, 'Run NMAP', 3);
INSERT INTO system_tasks (milestone_id, task_description, priority) VALUES (4, 'Map Tables', 2);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Proceeding with standard template', 2);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Waiting for network approval', 2);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (2, 'Requires VPC access', 2);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (3, 'High load observed', 2);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (4, 'Standard discovery phase', 2);
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Team Lead');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 2, 'Security Analyst');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (3, 2, 'Architect');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (4, 1, 'Manager');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (5, 2, 'Developer');