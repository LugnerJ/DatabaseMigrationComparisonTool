DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user_app;
CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_date DATE DEFAULT CURRENT_DATE,
    permission_level VARCHAR(20) DEFAULT 'read'
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
GRANT SELECT, INSERT, UPDATE ON users TO service_user_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_user_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user_app;
INSERT INTO users (username, email, role_level) VALUES ('admin', 'admin@sys.local', 9);
INSERT INTO projects (project_name, budget, status) VALUES ('Alpha Project', 50000.00, 'active');
INSERT INTO projects (project_name, budget, status) VALUES ('Beta Project', 75000.00, 'active');
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Database Schema Design', 1, 40);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'API Implementation', 2, 80);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Frontend Wireframes', 1, 20);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'User Testing', 3, 10);
ALTER TABLE users ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN cost_actual NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN complexity_index INTEGER;
ALTER TABLE projects ADD COLUMN client_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(100);
ALTER TABLE users ADD COLUMN profile_bio TEXT;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN audit_log TEXT;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_members ADD COLUMN role_description TEXT;
ALTER TABLE users ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN external_id VARCHAR(100);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN newsletter_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE projects ADD COLUMN wiki_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN last_password_reset TIMESTAMP;
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN performance_rating INTEGER;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE projects ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN sprint_duration_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN issue_tracking_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN badge_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN verification_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN template_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN risk_assessment_date DATE;
ALTER TABLE projects ADD COLUMN governance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE users ADD COLUMN auth_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN comment_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN profile_image_url VARCHAR(500);
ALTER TABLE users ADD COLUMN display_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN actual_cost NUMERIC(15, 2);
ALTER TABLE users ADD COLUMN registration_ip VARCHAR(45);
ALTER TABLE projects ADD COLUMN legal_compliance_check BOOLEAN;
ALTER TABLE projects ADD COLUMN security_clearance_required VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN last_modified_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(100);
ALTER TABLE projects ADD COLUMN secondary_technology VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_start_date DATE;
ALTER TABLE project_tasks ADD COLUMN actual_start_date DATE;
ALTER TABLE users ADD COLUMN security_question_1 VARCHAR(255);
ALTER TABLE users ADD COLUMN security_question_2 VARCHAR(255);
ALTER TABLE projects ADD COLUMN quarterly_review_required BOOLEAN;
ALTER TABLE projects ADD COLUMN stakeholders_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN assignee_type VARCHAR(20);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN mfa_secret VARCHAR(255);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE projects ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_tasks ADD COLUMN testing_requirements TEXT;
ALTER TABLE users ADD COLUMN work_anniversary DATE;
ALTER TABLE users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN strategic_alignment_score INTEGER;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE users ADD COLUMN salary_band VARCHAR(20);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN department_owner_id INTEGER;
ALTER TABLE projects ADD COLUMN kpi_goal_percentage NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN feature_flag_key VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN work_log_summary TEXT;
ALTER TABLE users ADD COLUMN manager_user_id INTEGER;
ALTER TABLE users ADD COLUMN office_building VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_color_hex VARCHAR(7);
ALTER TABLE projects ADD COLUMN archive_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN feedback_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE