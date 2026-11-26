DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS service_account_user;
CREATE ROLE service_account_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio_text TEXT
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    lead_user_id INTEGER REFERENCES users_profiles(user_id),
    status_code VARCHAR(20),
    priority_level INTEGER
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_description VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    task_description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(10, 2),
    due_date DATE
);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO users_profiles (user_id, username, email_address, dept_id, bio_text) VALUES (101, 'jdoe', 'jdoe@example.com', 1, 'Senior Developer');
INSERT INTO users_profiles (user_id, username, email_address, dept_id, bio_text) VALUES (102, 'asmith', 'asmith@example.com', 1, 'Junior Developer');
INSERT INTO projects (project_id, project_name, lead_user_id, status_code, priority_level) VALUES (500, 'Cloud Migration', 101, 'ACTIVE', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, estimated_hours) VALUES (1001, 500, 102, 'Setup environment', 12.5);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, estimated_hours) VALUES (1002, 500, 101, 'Architecture review', 40.0);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, estimated_hours) VALUES (1003, 500, 102, 'Database schema update', 24.0);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, estimated_hours) VALUES (1004, 500, 101, 'Security audit', 16.0);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, estimated_hours) VALUES (1005, 500, 102, 'Load testing', 8.0);
GRANT SELECT ON departments TO service_account_user;
GRANT SELECT ON users_profiles TO service_account_user;
GRANT SELECT ON projects TO service_account_user;
GRANT SELECT ON project_members TO service_account_user;
GRANT SELECT ON project_tasks TO service_account_user;
GRANT INSERT ON project_tasks TO service_account_user;
ALTER TABLE users_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN legacy_id INTEGER;
ALTER TABLE projects ADD COLUMN internal_category VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN is_primary_contact BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE users_profiles ADD COLUMN office_phone VARCHAR(30);
ALTER TABLE users_profiles ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN emergency_contact_phone VARCHAR(30);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN archived_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN epic_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feature_flag_key VARCHAR(100);
ALTER TABLE projects ADD COLUMN owner_group_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN timezone_offset INTEGER;
ALTER TABLE users_profiles ADD COLUMN work_start_time TIME;
ALTER TABLE users_profiles ADD COLUMN work_end_time TIME;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN invitation_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hourly_billing_rate NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN contract_expiry_date DATE;
ALTER TABLE project_tasks ADD COLUMN time_spent_total NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN time_remaining_estimate NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN reviewer_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN peer_review_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN build_version_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN commit_hash VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN branch_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN slack_channel_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(20);
ALTER TABLE projects ADD COLUMN confluence_space_key VARCHAR(20);
ALTER TABLE projects ADD COLUMN total_budget_allocated NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN maintenance_window_start TIMESTAMP;
ALTER TABLE projects ADD COLUMN maintenance_window_end TIMESTAMP;
ALTER TABLE projects ADD COLUMN auto_archive_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN deployment_pipeline_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN environment_configuration JSON;
ALTER TABLE projects ADD COLUMN security_compliance_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN disaster_recovery_plan_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN backup_retention_days INTEGER;
ALTER TABLE users_profiles ADD COLUMN employee_type VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN termination_date DATE;
ALTER TABLE users_profiles ADD COLUMN salary_grade_level VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE users_profiles ADD COLUMN linked_in_profile_url VARCHAR(500);
ALTER TABLE users_profiles ADD COLUMN github_username VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN stack_overflow_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN skills_summary TEXT;
ALTER TABLE users_profiles ADD COLUMN certificates_held TEXT;
ALTER TABLE users_profiles ADD COLUMN education_degree VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN years_of_experience INTEGER;
ALTER TABLE users_profiles ADD COLUMN primary_programming_language VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN secondary_location VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_of_department_user_id INTEGER;
ALTER TABLE departments ADD COLUMN monthly_operating_cost NUMERIC(15, 2);
ALTER TABLE project_members ADD COLUMN is_team_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN vacation_notice_period_days INTEGER;
ALTER TABLE project_members ADD COLUMN primary_skill_set TEXT;
ALTER TABLE project_members ADD COLUMN secondary_skill_set TEXT;
ALTER TABLE project_members ADD COLUMN project_engagement_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN display_order_index INTEGER;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN alarm_settings VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN work_type_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN effort_confidence_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN external_issue_tracker_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN source_repository_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN internal_ticket_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN customer_impact_level VARCHAR(20)