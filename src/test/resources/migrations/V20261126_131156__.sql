DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS app_user;
CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO app_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT,
    preferences TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES users_profiles(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role VARCHAR(50),
    joined_at DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    deadline TIMESTAMP,
    notes TEXT,
    complexity_score INTEGER,
    risk_level VARCHAR(20)
);
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO users_profiles (username, email, dept_id) VALUES ('alice_dev', 'alice@company.com', 1);
INSERT INTO users_profiles (username, email, dept_id) VALUES ('bob_mark', 'bob@company.com', 2);
INSERT INTO projects (project_name, description, status, manager_id) VALUES ('Cloud Migration', 'Migrate all servers', 'In Progress', 1);
INSERT INTO project_tasks (project_id, title, priority, assigned_to, complexity_score, risk_level) VALUES (1, 'Setup VPC', 1, 1, 8, 'High');
INSERT INTO project_tasks (project_id, title, priority, assigned_to, complexity_score, risk_level) VALUES (1, 'Database Schema', 2, 1, 5, 'Medium');
INSERT INTO project_tasks (project_id, title, priority, assigned_to, complexity_score, risk_level) VALUES (1, 'Refactor API', 1, 1, 9, 'Critical');
INSERT INTO project_tasks (project_id, title, priority, assigned_to, complexity_score, risk_level) VALUES (1, 'Security Audit', 3, 1, 4, 'Low');
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON users_profiles TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center INTEGER;
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN completed_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN status_log TEXT;
ALTER TABLE project_tasks ADD COLUMN phase_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN visibility_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN owner_dept_id INTEGER;
ALTER TABLE project_members ADD COLUMN permission_level INTEGER;
ALTER TABLE project_members ADD COLUMN reports_to INTEGER;
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN;
ALTER TABLE project_members ADD COLUMN base_location VARCHAR(50);
ALTER TABLE project_members ADD COLUMN skill_tags TEXT;
ALTER TABLE project_members ADD COLUMN availability_percent INTEGER;
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN social_security_hash TEXT;
ALTER TABLE users_profiles ADD COLUMN office_building VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN floor_number INTEGER;
ALTER TABLE users_profiles ADD COLUMN desk_number INTEGER;
ALTER TABLE users_profiles ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN is_taxable BOOLEAN;
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE departments ADD COLUMN audit_required BOOLEAN;
ALTER TABLE departments ADD COLUMN public_contact_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN branding_color VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_service_provider BOOLEAN;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN billing_cycle_days INTEGER;
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN next_review_date DATE;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE projects ADD COLUMN architecture_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE project_tasks ADD COLUMN QA_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN log_retention_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN notification_email_list TEXT;
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN recurrence_pattern VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN creation_source VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN ticket_system_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN approval_needed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN environment_vars TEXT;
ALTER TABLE project_tasks ADD COLUMN memory_limit_mb INTEGER;
ALTER TABLE project_tasks ADD COLUMN cpu_limit_percent INTEGER;
ALTER TABLE project_tasks ADD COLUMN storage_mount_path TEXT;
ALTER TABLE project_tasks ADD COLUMN backup_frequency_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN disaster_recovery_group VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN encryption_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN access_control_list TEXT;
ALTER TABLE project_tasks ADD COLUMN audit_log_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN secondary_contact_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN escalation_path_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dashboard_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN display_order INTEGER;
ALTER TABLE project_tasks ADD COLUMN icon_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN css_class_name VARCHAR(50)