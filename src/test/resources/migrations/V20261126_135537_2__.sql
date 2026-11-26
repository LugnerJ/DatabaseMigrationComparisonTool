DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    bio TEXT,
    profile_picture_url VARCHAR(500),
    preferred_language VARCHAR(10),
    timezone VARCHAR(50),
    failed_login_attempts INT DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT REFERENCES users(id),
    name VARCHAR(200) NOT NULL,
    description TEXT,
    status VARCHAR(50),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT FALSE,
    repository_url VARCHAR(500),
    priority INT,
    tags TEXT[],
    category VARCHAR(100),
    is_archived BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    access_level INT
);

CREATE TABLE user_projects (
    user_project_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(id),
    project_id INT REFERENCES projects(project_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INT,
    notes TEXT,
    is_lead BOOLEAN DEFAULT FALSE,
    department VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assignee_id INT REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50),
    due_date DATE,
    priority INT,
    estimated_hours INT,
    actual_hours INT,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    parent_task_id INT REFERENCES project_tasks(task_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON users TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN department_id INT;
ALTER TABLE users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users ADD COLUMN notification_preferences TEXT;
ALTER TABLE users ADD COLUMN sso_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN security_question TEXT;
ALTER TABLE users ADD COLUMN security_answer TEXT;
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN team_size INT;
ALTER TABLE projects ADD COLUMN server_cluster VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN billing_code VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(20);
ALTER TABLE projects ADD COLUMN git_branch VARCHAR(100);
ALTER TABLE projects ADD COLUMN staging_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN production_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN testing_framework VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN difficulty_level INT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE project_tasks ADD COLUMN evidence_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN quality_score INT;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT;
ALTER TABLE project_tasks ADD COLUMN flagged_by_system BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN start_timestamp TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN tags_list TEXT[];
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_code VARCHAR(50);
ALTER TABLE user_projects ADD COLUMN availability_percent INT;
ALTER TABLE user_projects ADD COLUMN skill_set TEXT;
ALTER TABLE user_projects ADD COLUMN clearance_level INT;
ALTER TABLE user_projects ADD COLUMN reporting_manager VARCHAR(255);
ALTER TABLE user_projects ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE user_projects ADD COLUMN work_shift VARCHAR(50);
ALTER TABLE user_projects ADD COLUMN location_restriction VARCHAR(100);
ALTER TABLE user_projects ADD COLUMN cost_center VARCHAR(100);
ALTER TABLE user_projects ADD COLUMN is_mentor BOOLEAN DEFAULT FALSE;
ALTER TABLE user_projects ADD COLUMN mentee_id INT;
ALTER TABLE user_projects ADD COLUMN training_status VARCHAR(100);
ALTER TABLE user_projects ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE user_projects ADD COLUMN access_expiry_date DATE;
ALTER TABLE user_projects ADD COLUMN project_role_description TEXT;
ALTER TABLE user_projects ADD COLUMN project_goals TEXT;