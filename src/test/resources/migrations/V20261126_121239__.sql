DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS auditor_role;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    location_city VARCHAR(50),
    budget_limit NUMERIC(15, 2),
    manager_name VARCHAR(100)
);
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    job_title VARCHAR(50),
    hire_date DATE,
    is_admin BOOLEAN DEFAULT FALSE,
    failed_attempts INTEGER DEFAULT 0,
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    lead_user_id INTEGER REFERENCES users(user_id),
    status VARCHAR(20) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1,
    description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    client_name VARCHAR(100)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    category VARCHAR(50)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_attachments (
    attachment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    file_path VARCHAR(500) NOT NULL,
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    file_size_bytes BIGINT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE auditor_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_attachments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_role;
INSERT INTO departments (dept_name, dept_code, location_city, budget_limit) VALUES ('Engineering', 'ENG', 'New York', 500000.00);
INSERT INTO departments (dept_name, dept_code, location_city, budget_limit) VALUES ('Human Resources', 'HR', 'San Francisco', 150000.00);
INSERT INTO users (username, email, password_hash, dept_id, first_name, last_name) VALUES ('jdoe', 'jdoe@example.com', 'hash123', 1, 'John', 'Doe');
INSERT INTO users (username, email, password_hash, dept_id, first_name, last_name) VALUES ('asmith', 'asmith@example.com', 'hash456', 2, 'Alice', 'Smith');
INSERT INTO projects (project_name, start_date, lead_user_id, status, client_name) VALUES ('Database Migration', '2023-10-01', 1, 'active', 'Global Corp');
INSERT INTO tasks (project_id, assigned_to, title, complexity_score, category) VALUES (1, 1, 'Setup Database', 5, 'Backend');
INSERT INTO tasks (project_id, assigned_to, title, complexity_score, category) VALUES (1, 2, 'Define User Roles', 3, 'Security');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_spent NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(50);
ALTER TABLE departments ADD COLUMN requires_vpn BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN time_estimate_minutes INTEGER;
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Security Consultant');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initialized core tables.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Permissions finalized.');
UPDATE projects SET progress_percentage = 25 WHERE project_id = 1;
UPDATE tasks SET is_completed = TRUE WHERE task_id = 1;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'jdoe';
UPDATE departments SET budget_limit = 550000.00 WHERE dept_code = 'ENG';
INSERT INTO task_attachments (task_id, file_path, file_size_bytes) VALUES (1, '/files/schema_v1.sql', 1024);
INSERT INTO task_attachments (task_id, file_path, file_size_bytes) VALUES (2, '/files/security_matrix.pdf', 2048);
ALTER TABLE tasks ADD COLUMN priority_string VARCHAR(20);
ALTER TABLE tasks ADD COLUMN verified_by_id INTEGER;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_attachments ADD COLUMN uploader_ip VARCHAR(45);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE users ADD COLUMN twitter_handle VARCHAR(50);
ALTER TABLE users ADD COLUMN github_handle VARCHAR(50);
ALTER TABLE projects ADD COLUMN jira_ticket_link VARCHAR(500);
ALTER TABLE tasks ADD COLUMN sprint_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE projects ADD COLUMN external_client_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_start_date DATE;
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE users ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN quality_gate_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN mailing_list_address VARCHAR(255);
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(100);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE tasks ADD COLUMN technical_debt_note TEXT;
ALTER TABLE task_attachments ADD COLUMN checksum_sha256 VARCHAR(64);
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN task_parent_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN regulatory_compliance_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN environment_target VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN hours_allocated_weekly INTEGER;
ALTER TABLE users ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_assessment_rating VARCHAR(10);
ALTER TABLE tasks ADD COLUMN automated_testing_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN energy_efficiency_rating VARCHAR(5);
ALTER TABLE users ADD COLUMN sso_identifier VARCHAR(255);
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN skill_set_utilized VARCHAR(255);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN roadmap_link VARCHAR(500);
ALTER TABLE tasks ADD COLUMN acceptance_criteria_text TEXT;
ALTER TABLE task_comments ADD COLUMN edit_history_count INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN effort_estimate_hours DECIMAL(10,2);
ALTER TABLE projects ADD COLUMN project_owner_id INTEGER;
ALTER TABLE departments ADD COLUMN accounting_ledger_code VARCHAR(20);
ALTER TABLE users ADD COLUMN timezone_offset INTEGER;
ALTER TABLE tasks ADD COLUMN task_dependency_chain VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN effort_actual_hours DECIMAL(10,2);
ALTER TABLE users ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE tasks ADD COLUMN definition_of_done_confirmed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN business_unit_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE tasks ADD COLUMN ui_design_reference_url VARCHAR(500);
ALTER TABLE users ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_satisfaction_score INTEGER;
ALTER TABLE tasks ADD COLUMN api_endpoint_reference VARCHAR(500);
ALTER TABLE users ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN project_lifecycle_stage VARCHAR(50);
ALTER TABLE tasks ADD COLUMN security_scan_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN overhead_percentage DECIMAL(5,2);
ALTER TABLE users ADD COLUMN time_tracking_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_currency VARCHAR(3);
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN projected_revenue NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN sprint_points_assigned INTEGER;
ALTER TABLE users ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN steering_group_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN testing_phase VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_access_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN code_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN workspace_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_subtask BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE projects ADD COLUMN project_template_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN task_type_code VARCHAR(10);
ALTER TABLE users ADD COLUMN desk_number VARCHAR(10)