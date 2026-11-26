DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(50),
    department_id INTEGER,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    security_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    owner_id INTEGER,
    priority_rank INTEGER,
    is_internal BOOLEAN,
    created_by INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    details TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    completed_at TIMESTAMP,
    is_urgent BOOLEAN,
    complexity_score INTEGER,
    dependency_task_id INTEGER,
    category VARCHAR(100)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP,
    visibility_level INTEGER,
    is_edited BOOLEAN,
    reaction_code VARCHAR(10),
    attachment_ref VARCHAR(255),
    thread_id INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(255),
    assigned_date DATE,
    hours_allocated INTEGER,
    billing_rate NUMERIC(10, 2),
    is_primary BOOLEAN,
    supervisor_id INTEGER,
    work_location VARCHAR(100)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON users TO project_manager;
GRANT SELECT ON task_comments TO project_manager;

GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address_line_1 VARCHAR(255);
ALTER TABLE users ADD COLUMN address_line_2 VARCHAR(255);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE users ADD COLUMN country VARCHAR(100);
ALTER TABLE users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE users ADD COLUMN manager_id INTEGER;
ALTER TABLE users ADD COLUMN office_building VARCHAR(100);
ALTER TABLE users ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE users ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE users ADD COLUMN slack_handle VARCHAR(100);

ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN steering_committee_members TEXT;
ALTER TABLE projects ADD COLUMN quarterly_review_date DATE;
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN vendor_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN backup_frequency VARCHAR(50);
ALTER TABLE projects ADD COLUMN disaster_recovery_plan_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;

ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN external_ticket_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN qa_verified BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN last_reviewed_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_comments TEXT;
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feature_flag_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN tech_debt_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN automated_test_coverage FLOAT;
ALTER TABLE project_tasks ADD COLUMN complexity_level_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN ui_design_reference VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN api_contract_id VARCHAR(100);

ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE task_comments ADD COLUMN emoji_set VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN file_size_bytes INTEGER;
ALTER TABLE task_comments ADD COLUMN mime_type VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE task_comments ADD COLUMN mention_list TEXT;
ALTER TABLE task_comments ADD COLUMN sensitivity_mark VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reply_count INTEGER;
ALTER TABLE task_comments ADD COLUMN last_modified TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN is_automated_system_msg BOOLEAN;
ALTER TABLE task_comments ADD COLUMN original_message_hash VARCHAR(256);
ALTER TABLE task_comments ADD COLUMN markdown_enabled BOOLEAN;

ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN offboarding_date DATE;
ALTER TABLE project_assignments ADD COLUMN exit_survey_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating FLOAT;
ALTER TABLE project_assignments ADD COLUMN skills_utilized TEXT;
ALTER TABLE project_assignments ADD COLUMN training_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN internal_transfer_requested BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN equipment_issued_ids TEXT;
ALTER TABLE project_assignments ADD COLUMN access_rights_granted TEXT;
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN timesheet_approval_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billable_hours_reported FLOAT;
ALTER TABLE project_assignments ADD COLUMN bonus_eligibility BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(50)