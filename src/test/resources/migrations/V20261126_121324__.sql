DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS user_accounts;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS guest_user;
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE guest_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2)
);
CREATE TABLE user_accounts (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    salary INTEGER,
    performance_score INTEGER,
    contract_start DATE,
    years_experience INTEGER
);
CREATE TABLE users_profiles (
    profile_id INTEGER PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES user_accounts(user_id),
    bio TEXT,
    avatar_url VARCHAR(255),
    social_handle VARCHAR(50),
    hobbies TEXT[],
    is_public BOOLEAN DEFAULT FALSE,
    theme_preference VARCHAR(20)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES user_accounts(user_id),
    priority_level INTEGER,
    budget_allocated INTEGER
);
CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_accounts(user_id),
    role_description VARCHAR(50),
    joined_date DATE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_accounts(user_id),
    task_description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    effort_hours INTEGER
);
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON user_accounts TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO guest_user;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'Building B', 100000);
INSERT INTO user_accounts (user_id, username, email, dept_id, salary, performance_score) VALUES (101, 'john_doe', 'john@example.com', 1, 85000, 95);
INSERT INTO user_accounts (user_id, username, email, dept_id, salary, performance_score) VALUES (102, 'jane_smith', 'jane@example.com', 1, 92000, 98);
INSERT INTO projects (project_id, project_name, manager_id, priority_level, budget_allocated) VALUES (10, 'Migration Alpha', 101, 1, 50000);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, effort_hours) VALUES (5001, 10, 102, 'Setup DB Schema', 20);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, effort_hours) VALUES (5002, 10, 102, 'Index Optimization', 15);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, effort_hours) VALUES (5003, 10, 101, 'Permission Review', 5);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, effort_hours) VALUES (5004, 10, 101, 'User Role Mapping', 10);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, effort_hours) VALUES (5005, 10, 101, 'Audit Logs Setup', 8);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, effort_hours) VALUES (5006, 10, 102, 'Security Hardening', 25);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, effort_hours) VALUES (5007, 10, 102, 'Backup Config', 12);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, effort_hours) VALUES (5008, 10, 101, 'Performance Monitoring', 18);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, effort_hours) VALUES (5009, 10, 102, 'API Integration', 40);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, effort_hours) VALUES (5010, 10, 101, 'Documentation', 30);
ALTER TABLE user_accounts ADD COLUMN home_address VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN status_code INTEGER;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(100);
ALTER TABLE user_accounts ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE project_members ADD COLUMN hours_per_week INTEGER;
ALTER TABLE user_accounts ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE user_accounts ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE user_accounts ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN version_number INTEGER;
ALTER TABLE user_accounts ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES user_accounts(user_id);
ALTER TABLE project_members ADD COLUMN skill_level VARCHAR(20);
ALTER TABLE user_accounts ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(30);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE user_accounts ADD COLUMN bank_account VARCHAR(30);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE user_accounts ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE user_accounts ADD COLUMN referral_source VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(10,2);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE user_accounts ADD COLUMN access_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE user_accounts ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE user_accounts ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN tag_list VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN ticket_number VARCHAR(50);
ALTER TABLE user_accounts ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN;
ALTER TABLE user_accounts ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE projects ADD COLUMN repo_link VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN;
ALTER TABLE user_accounts ADD COLUMN work_station_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN wiki_link VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN approved_by INTEGER;
ALTER TABLE user_accounts ADD COLUMN vacation_days_left INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN automated_test_link VARCHAR(255);
ALTER TABLE user_accounts ADD COLUMN training_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN q_factor NUMERIC(5,2);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE user_accounts ADD COLUMN certification_count INTEGER;
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN escalation_path VARCHAR(50);
ALTER TABLE user_accounts ADD COLUMN desk_location VARCHAR(50);
ALTER TABLE projects ADD COLUMN customer_segment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN related_url VARCHAR(255);
ALTER TABLE user_accounts ADD COLUMN current_project_id INTEGER;
ALTER TABLE projects ADD COLUMN financial_model VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN time_spent_total INTEGER;
ALTER TABLE user_accounts ADD COLUMN is_on_probation BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE user_accounts ADD COLUMN social_security_num VARCHAR(20);
ALTER TABLE projects ADD COLUMN growth_projection NUMERIC(5,2);
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE user_accounts ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN success_metrics TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE user_accounts ADD COLUMN mentor_id INTEGER;
ALTER TABLE projects ADD COLUMN client_representative VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE user_accounts ADD COLUMN security_clearance_date DATE;
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_public_visible BOOLEAN;
ALTER TABLE user_accounts ADD COLUMN last_performance_review DATE;
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN workflow_stage VARCHAR(50);
ALTER TABLE user_accounts ADD COLUMN team_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN roadmap_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN internal_priority INTEGER;
ALTER TABLE user_accounts ADD COLUMN next_review_date DATE;
ALTER TABLE projects ADD COLUMN domain_area VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN log_entry_id VARCHAR(50);
ALTER TABLE user_accounts ADD COLUMN primary_role_id INTEGER;
ALTER TABLE projects ADD COLUMN board_link VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sprint_id VARCHAR(50);
ALTER TABLE user_accounts ADD COLUMN account_expiry_date DATE;
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES user_accounts(user_id);
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE user_accounts ADD COLUMN preferred_timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE user_accounts ADD COLUMN login_attempts INTEGER;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN last_committer_id INTEGER;
ALTER TABLE user_accounts ADD COLUMN session_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN build_id VARCHAR(50);
ALTER TABLE user_accounts ADD COLUMN secondary_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN issue_type VARCHAR(50);
ALTER TABLE user_accounts ADD COLUMN ppe_size VARCHAR(10);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_completion_date DATE;
ALTER TABLE user_accounts ADD COLUMN biometric_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE user_accounts ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN status_description TEXT;
ALTER TABLE project_tasks ADD COLUMN time_tracker_enabled BOOLEAN;