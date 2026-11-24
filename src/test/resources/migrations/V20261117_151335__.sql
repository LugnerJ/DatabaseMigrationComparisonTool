DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    created_by INT REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INT,
    status VARCHAR(50),
    estimated_hours INT,
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES users(user_id),
    assigned_by INT REFERENCES users(user_id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;

INSERT INTO users (username, email) VALUES ('admin', 'admin@company.com');
INSERT INTO projects (name, description, budget, created_by) VALUES ('Project Alpha', 'Main architecture overhaul', 50000.00, 1);
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Setup DB', 1, 'In Progress');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial migration completed successfully');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN tags VARCHAR(500);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN customer_name VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE task_comments ADD COLUMN reaction_code INT;
ALTER TABLE project_members ADD COLUMN hours_allocated INT;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN;
ALTER TABLE project_members ADD COLUMN access_level INT;
ALTER TABLE project_members ADD COLUMN department_id INT;
ALTER TABLE project_assignments ADD COLUMN is_temporary BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN shift_id INT;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN archive_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN feedback_score INT;
ALTER TABLE projects ADD COLUMN external_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN milestone_id INT;
ALTER TABLE project_tasks ADD COLUMN issue_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE users ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE project_members ADD COLUMN performance_rating INT;
ALTER TABLE project_members ADD COLUMN vacation_start DATE;
ALTER TABLE project_members ADD COLUMN vacation_end DATE;
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN task_load_percentage INT;
ALTER TABLE users ADD COLUMN slack_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN ticket_reference VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE project_members ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE users ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN subtask_count INT;
ALTER TABLE project_assignments ADD COLUMN location_id INT;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN fiscal_year INT;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INT;
ALTER TABLE project_members ADD COLUMN onboarding_status VARCHAR(50);
ALTER TABLE users ADD COLUMN audit_log_active BOOLEAN;
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN dependency_ids VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN sentiment_score INT;
ALTER TABLE project_members ADD COLUMN project_history_id INT;
ALTER TABLE users ADD COLUMN password_expiry_date DATE;
ALTER TABLE projects ADD COLUMN legal_compliance_check BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN log_time_id INT;
ALTER TABLE project_members ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN source_branch VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN thread_id INT;
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users ADD COLUMN ip_whitelist TEXT;
ALTER TABLE projects ADD COLUMN wiki_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN automation_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN total_milestones INT;
ALTER TABLE project_tasks ADD COLUMN is_template BOOLEAN;
ALTER TABLE project_members ADD COLUMN access_expiry_date TIMESTAMP;
ALTER TABLE users ADD COLUMN organization_unit VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level INT;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INT;
ALTER TABLE task_comments ADD COLUMN visibility_flag INT;
ALTER TABLE project_members ADD COLUMN performance_cycle_id INT;
ALTER TABLE users ADD COLUMN custom_settings_blob TEXT;
ALTER TABLE projects ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE project_members ADD COLUMN is_active_contractor BOOLEAN;
ALTER TABLE users ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN retention_policy_id INT;
ALTER TABLE project_tasks ADD COLUMN severity_level INT;
ALTER TABLE project_members ADD COLUMN mentor_id INT;
ALTER TABLE users ADD COLUMN manager_user_id INT;
ALTER TABLE projects ADD COLUMN quarterly_goal_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN estimation_methodology VARCHAR(50);
ALTER TABLE project_members ADD COLUMN role_description TEXT;
ALTER TABLE users ADD COLUMN dashboard_layout_id INT;
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN workflow_id INT;
ALTER TABLE project_members ADD COLUMN last_review_date TIMESTAMP;
ALTER TABLE users ADD COLUMN data_privacy_consent BOOLEAN;
ALTER TABLE projects ADD COLUMN data_sovereignty_region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN test_coverage_percentage INT;
ALTER TABLE project_members ADD COLUMN full_time_equivalent_ratio NUMERIC(3,2);
ALTER TABLE users ADD COLUMN auth_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN archiver_user_id INT;
ALTER TABLE project_tasks ADD COLUMN archive_status BOOLEAN;
ALTER TABLE project_members ADD COLUMN training_status VARCHAR(50);
ALTER TABLE users ADD COLUMN onboarding_date DATE;
ALTER TABLE projects ADD COLUMN project_charter_url VARCHAR(500)