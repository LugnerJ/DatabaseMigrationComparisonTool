DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS dev_team;
DROP ROLE IF EXISTS auditor_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    status VARCHAR(50),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES user_profiles(id)
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    milestone_name VARCHAR(200),
    target_date DATE
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES user_profiles(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role VARCHAR(100)
);

CREATE ROLE dev_team;
CREATE ROLE auditor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT ON tasks, projects, project_assignments TO dev_team;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Operations', 250000.00);

INSERT INTO user_profiles (username, email, department_id) VALUES ('alice_dev', 'alice@company.com', 1);
INSERT INTO user_profiles (username, email, department_id) VALUES ('bob_mgr', 'bob@company.com', 2);

INSERT INTO projects (name, status, start_date, owner_id) VALUES ('Database Migration', 'In Progress', '2023-10-01', 2);
INSERT INTO projects (name, status, start_date, owner_id) VALUES ('Cloud Infrastructure', 'Planned', '2023-11-15', 2);

INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Refactor Schemas', 1, 40);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Optimize Indexing', 2, 20);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Setup Terraform', 1, 60);

INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 1, 'Lead Developer');

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE tasks ADD COLUMN difficulty_level INTEGER;
ALTER TABLE user_profiles ADD COLUMN full_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN completion_status BOOLEAN;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE;
ALTER TABLE tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN gate_keeper VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN flagged_for_review BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE tasks ADD COLUMN automated_task_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN review_meeting_date DATE;
ALTER TABLE task_comments ADD COLUMN attachment_url VARCHAR(512);
ALTER TABLE project_assignments ADD COLUMN project_lead_flag BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN account_expiry_date DATE;
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN kpi_threshold NUMERIC(10, 2);
ALTER TABLE task_comments ADD COLUMN sentiment_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN authentication_method VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN epic_id INTEGER;
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN milestone_weight INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN temporary_access_flag BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE tasks ADD COLUMN blocker_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE project_milestones ADD COLUMN priority_weight INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN notification_preference BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN ip_whitelist TEXT;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN;
ALTER TABLE tasks ADD COLUMN due_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_milestones ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edited_by_user_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN time_tracking_enabled BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN bio TEXT;
ALTER TABLE departments ADD COLUMN internal_email_alias VARCHAR(100);
ALTER TABLE tasks ADD COLUMN subtask_count INTEGER;
ALTER TABLE projects ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN related_department_id INTEGER;
ALTER TABLE task_comments ADD COLUMN mentioned_users VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN daily_capacity_limit INTEGER;
ALTER TABLE user_profiles ADD COLUMN favorite_theme VARCHAR(50);
ALTER TABLE departments ADD COLUMN maintenance_window_day VARCHAR(20);
ALTER TABLE tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE project_milestones ADD COLUMN milestone_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN original_content TEXT;
ALTER TABLE project_assignments ADD COLUMN work_remote_allowed BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN expected_outcome TEXT;
ALTER TABLE task_comments ADD COLUMN platform_source VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN active_contract_flag BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN profile_picture_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE tasks ADD COLUMN technical_debt_indicator BOOLEAN;
ALTER TABLE projects ADD COLUMN project_charter_url VARCHAR(512);
ALTER TABLE project_milestones ADD COLUMN dependency_on_external_team BOOLEAN;
ALTER TABLE task_comments ADD COLUMN urgency_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN max_headcount INTEGER;
ALTER TABLE tasks ADD COLUMN testing_required_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE project_milestones ADD COLUMN actual_delivery_date DATE;
ALTER TABLE task_comments ADD COLUMN encrypted_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN team_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN referral_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN primary_technology_stack VARCHAR(100);
ALTER TABLE tasks ADD COLUMN refactor_needed_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN sunset_date DATE;
ALTER TABLE project_milestones ADD COLUMN progress_notes TEXT;
ALTER TABLE task_comments ADD COLUMN comment_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE user_profiles ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE departments ADD COLUMN holiday_calendar_id INTEGER;
ALTER TABLE tasks ADD COLUMN environment_scope VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_leader_notes TEXT;
ALTER TABLE project_milestones ADD COLUMN sign_off_by_user_id INTEGER;
ALTER TABLE task_comments ADD COLUMN system_log_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN custom_preferences_key VARCHAR(50)