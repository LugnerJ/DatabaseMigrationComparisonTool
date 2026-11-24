DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    login_count INTEGER DEFAULT 0
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    status VARCHAR(50)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INTEGER,
    estimated_hours INTEGER,
    due_date DATE
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(50)
);
INSERT INTO users (user_id, username, email) VALUES (1, 'admin', 'admin@example.com');
INSERT INTO projects (project_id, project_name, budget) VALUES (101, 'Alpha', 50000.00);
INSERT INTO tasks (task_id, project_id, title) VALUES (1001, 101, 'Database Schema Setup');
INSERT INTO project_members (member_id, user_id, project_id) VALUES (5001, 1, 101);
GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT ON users TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON tasks TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN assigned_user_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE tasks ADD COLUMN completed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN description TEXT;
ALTER TABLE project_members ADD COLUMN joined_date DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE users ADD COLUMN address VARCHAR(500);
ALTER TABLE tasks ADD COLUMN difficulty_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN location VARCHAR(200);
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE projects ADD COLUMN currency_code CHAR(3);
ALTER TABLE users ADD COLUMN authentication_method VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE users ADD COLUMN reset_token VARCHAR(255);
ALTER TABLE tasks ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE users ADD COLUMN language_code CHAR(2);
ALTER TABLE tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE users ADD COLUMN timezone VARCHAR(100);
ALTER TABLE tasks ADD COLUMN feedback TEXT;
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(1000);
ALTER TABLE tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(50);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE tasks ADD COLUMN milestone_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE users ADD COLUMN theme_setting VARCHAR(50);
ALTER TABLE tasks ADD COLUMN task_category VARCHAR(100);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN quality_rating NUMERIC(3, 2);
ALTER TABLE users ADD COLUMN signup_ip_address VARCHAR(45);
ALTER TABLE tasks ADD COLUMN audit_notes TEXT;
ALTER TABLE projects ADD COLUMN project_lead_user_id INTEGER;
ALTER TABLE users ADD COLUMN newsletter_subscription BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN custom_field_1 VARCHAR(255);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE tasks ADD COLUMN custom_field_2 VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN custom_field_3 VARCHAR(255);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN custom_field_4 VARCHAR(255);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(255);
ALTER TABLE users ADD COLUMN alternate_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN custom_field_5 VARCHAR(255);
ALTER TABLE projects ADD COLUMN reporting_period VARCHAR(50);
ALTER TABLE users ADD COLUMN social_handle VARCHAR(255);
ALTER TABLE tasks ADD COLUMN task_owner_id INTEGER;
ALTER TABLE projects ADD COLUMN infrastructure_requirements TEXT;
ALTER TABLE users ADD COLUMN primary_group_id INTEGER;
ALTER TABLE tasks ADD COLUMN execution_order INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_contact VARCHAR(255);
ALTER TABLE users ADD COLUMN notification_preference VARCHAR(50);
ALTER TABLE tasks ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(100);
ALTER TABLE users ADD COLUMN security_level_clearance INTEGER;
ALTER TABLE tasks ADD COLUMN auto_escalate BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN growth_index NUMERIC(5, 2);
ALTER TABLE users ADD COLUMN public_profile_visible BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN workflow_id INTEGER;
ALTER TABLE projects ADD COLUMN legal_clearance_status VARCHAR(50);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE projects ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN environmental_impact_score INTEGER;
ALTER TABLE users ADD COLUMN workspace_id INTEGER;
ALTER TABLE tasks ADD COLUMN sub_project_id INTEGER;
ALTER TABLE projects ADD COLUMN operational_cost NUMERIC(15, 2);
ALTER TABLE users ADD COLUMN verification_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN resource_allocation_percentage INTEGER;
ALTER TABLE projects ADD COLUMN market_segment VARCHAR(100)