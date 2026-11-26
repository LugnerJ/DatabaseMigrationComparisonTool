DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_system (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login_attempt TIMESTAMP,
    login_count INTEGER DEFAULT 0
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_system(user_id),
    status VARCHAR(50),
    department_code VARCHAR(10)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_assigned VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER,
    assigned_to INTEGER REFERENCES users_system(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours DECIMAL(10, 2),
    actual_hours DECIMAL(10, 2)
);
INSERT INTO users_system (user_id, username, email_address) VALUES (1, 'admin_user', 'admin@enterprise.com');
INSERT INTO users_system (user_id, username, email_address) VALUES (2, 'dev_user', 'dev@enterprise.com');
INSERT INTO projects (project_id, project_name, description, budget, manager_id) VALUES (101, 'Alpha', 'Infrastructure Migration', 50000.00, 1);
INSERT INTO project_tasks (project_id, task_description, priority_level, assigned_to) VALUES (101, 'Setup Database', 1, 2);
INSERT INTO project_tasks (project_id, task_description, priority_level, assigned_to) VALUES (101, 'Configure Networking', 2, 2);
GRANT SELECT ON users_system TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE project_members ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE users_system ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users_system ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN certifications TEXT;
ALTER TABLE project_members ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE users_system ADD COLUMN skype_handle VARCHAR(100);
ALTER TABLE users_system ADD COLUMN slack_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE project_members ADD COLUMN direct_report_count INTEGER;
ALTER TABLE project_members ADD COLUMN office_desk_id VARCHAR(10);
ALTER TABLE users_system ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE users_system ADD COLUMN github_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE project_members ADD COLUMN remote_work_ratio NUMERIC(5, 2);
ALTER TABLE project_members ADD COLUMN language_skill_set TEXT;
ALTER TABLE users_system ADD COLUMN bio TEXT;
ALTER TABLE users_system ADD COLUMN profile_picture_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN tech_stack_tags TEXT;
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_members ADD COLUMN access_key_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE users_system ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE users_system ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN license_key VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN performance_metric_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN test_coverage_percentage NUMERIC(5, 2);
ALTER TABLE project_members ADD COLUMN preferred_working_hours VARCHAR(50);
ALTER TABLE project_members ADD COLUMN mentoring_id INTEGER;
ALTER TABLE users_system ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE users_system ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN q1_revenue NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN q2_revenue NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN epic_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN parking_spot_id VARCHAR(10);
ALTER TABLE project_members ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users_system ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN quarterly_bonus_pool NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN severity_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN resolution_time_minutes INTEGER;
ALTER TABLE project_members ADD COLUMN total_overtime_hours NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN skill_level_rating INTEGER;
ALTER TABLE users_system ADD COLUMN security_question_1 VARCHAR(255);
ALTER TABLE users_system ADD COLUMN security_answer_1 VARCHAR(255);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN board_column_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_members ADD COLUMN performance_rating_annual NUMERIC(3, 2);
ALTER TABLE project_members ADD COLUMN promotion_eligibility_date DATE;
ALTER TABLE users_system ADD COLUMN home_address TEXT;
ALTER TABLE users_system ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN owner_group_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN automated_test_run_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN code_review_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN primary_assignment_site VARCHAR(50);
ALTER TABLE project_members ADD COLUMN secondary_assignment_site VARCHAR(50);
ALTER TABLE users_system ADD COLUMN employment_start_date DATE;
ALTER TABLE users_system ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN hardware_requirements_list TEXT;
ALTER TABLE projects ADD COLUMN software_requirements_list TEXT;
ALTER TABLE project_tasks ADD COLUMN change_log_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN ticket_reference_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN disciplinary_record_id INTEGER;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE users_system ADD COLUMN password_expiry_date DATE;
ALTER TABLE users_system ADD COLUMN force_password_change BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_vision_statement TEXT;
ALTER TABLE projects ADD COLUMN mission_critical_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN jira_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN confluence_url VARCHAR(500);
ALTER TABLE project_members ADD COLUMN salary_band_id INTEGER;
ALTER TABLE project_members ADD COLUMN full_time_equivalent_ratio NUMERIC(3, 2);
ALTER TABLE users_system ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE users_system ADD COLUMN suffix VARCHAR(10);