DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP ROLE IF EXISTS app_manager;
DROP ROLE IF EXISTS app_viewer;
CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    email VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP,
    user_role VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    status_code VARCHAR(20),
    department_id INTEGER,
    created_by INTEGER REFERENCES users_auth(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    role_assignment VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    task_description TEXT,
    assigned_to INTEGER REFERENCES users_auth(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    severity_level VARCHAR(20),
    complexity_score INTEGER,
    milestone_id INTEGER
);
CREATE ROLE app_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_manager;
GRANT SELECT ON projects TO app_viewer;
GRANT SELECT ON project_tasks TO app_viewer;
GRANT SELECT ON project_members TO app_viewer;
INSERT INTO users_auth (username, password_hash, user_role) VALUES ('admin_user', 'iAmAHighlySecure!Password!1', 'admin');
INSERT INTO projects (title, description, budget, start_date, status_code) VALUES ('Alpha Project', 'Core Infrastructure', 50000.00, '2023-01-01', 'ACTIVE');
INSERT INTO projects (title, description, budget, start_date, status_code) VALUES ('Beta Project', 'Frontend Overhaul', 75000.00, '2023-02-01', 'PLANNING');
INSERT INTO project_tasks (project_id, task_name, task_description, complexity_score) VALUES (1, 'Database Schema', 'Normalize tables', 8);
INSERT INTO project_tasks (project_id, task_name, task_description, complexity_score) VALUES (1, 'API Documentation', 'Write swagger specs', 3);
INSERT INTO project_tasks (project_id, task_name, task_description, complexity_score) VALUES (1, 'Unit Testing', 'Cover core logic', 5);
INSERT INTO project_tasks (project_id, task_name, task_description, complexity_score) VALUES (2, 'UX Research', 'Interview stakeholders', 6);
INSERT INTO project_tasks (project_id, task_name, task_description, complexity_score) VALUES (2, 'UI Components', 'Build design system', 9);
INSERT INTO project_tasks (project_id, task_name, task_description, complexity_score) VALUES (2, 'Accessibility Audit', 'Compliance check', 4);
ALTER TABLE projects ADD COLUMN version_code INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE users_auth ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN secret_key VARCHAR(100);
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN category_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN risk_factor INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE users_auth ADD COLUMN bio TEXT;
ALTER TABLE users_auth ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE users_auth ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users_auth ADD COLUMN locale VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(200);
ALTER TABLE projects ADD COLUMN archived_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_members ADD COLUMN title_override VARCHAR(100);
ALTER TABLE project_members ADD COLUMN vacation_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN kpi_goal VARCHAR(200);
ALTER TABLE projects ADD COLUMN performance_metric VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_graph VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE users_auth ADD COLUMN reset_token_expiry TIMESTAMP;
ALTER TABLE project_members ADD COLUMN remote_work_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN project_logo_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN project_website VARCHAR(500);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(50);
ALTER TABLE projects ADD COLUMN team_capacity INTEGER;
ALTER TABLE projects ADD COLUMN utilization_rate NUMERIC(5,2);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN peer_reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN auto_close_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN feedback_summary TEXT;
ALTER TABLE users_auth ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE users_auth ADD COLUMN department_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN project_security_clearance INTEGER;
ALTER TABLE project_members ADD COLUMN training_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN escalation_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN iso_certified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN board_column VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN epic_link VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN original_estimate_hours INTEGER;
ALTER TABLE users_auth ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE users_auth ADD COLUMN secondary_language VARCHAR(50);
ALTER TABLE users_auth ADD COLUMN account_expiry_date DATE;
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE projects ADD COLUMN financial_audit_date DATE;
ALTER TABLE projects ADD COLUMN quarterly_review_month INTEGER;
ALTER TABLE projects ADD COLUMN feedback_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN script_execution_log VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN failure_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN last_failure_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE users_auth ADD COLUMN oauth_provider VARCHAR(50);
ALTER TABLE users_auth ADD COLUMN oauth_uid VARCHAR(255);
ALTER TABLE project_members ADD COLUMN base_salary_tier VARCHAR(20);
ALTER TABLE project_members ADD COLUMN bonus_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN infrastructure_cost_estimate NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN operational_overhead NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN license_key_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN data_migration_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN source_database_ref VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN destination_database_ref VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN active_session_count INTEGER DEFAULT 0;
ALTER TABLE users_auth ADD COLUMN session_timeout_minutes INTEGER DEFAULT 30;
ALTER TABLE project_members ADD COLUMN project_specific_alias VARCHAR(100);
ALTER TABLE project_members ADD COLUMN display_name_override VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN launch_checklist_complete BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN checklist_items_json TEXT;
ALTER TABLE project_tasks ADD COLUMN recurring_task_pattern VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN next_run_time TIMESTAMP;
ALTER TABLE users_auth ADD COLUMN profile_privacy_level VARCHAR(20);
ALTER TABLE users_auth ADD COLUMN search_visibility BOOLEAN DEFAULT TRUE