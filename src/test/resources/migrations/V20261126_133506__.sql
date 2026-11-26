DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE users_profiles (
    user_id INT PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    full_name VARCHAR(200),
    contact_number VARCHAR(50),
    department_code VARCHAR(20)
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(250) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT,
    dept_id INT REFERENCES company_departments(dept_id),
    total_estimated_hours INT,
    actual_hours INT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_profiles(user_id),
    role_assigned VARCHAR(100),
    joined_date DATE,
    hourly_rate NUMERIC(10, 2)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    description TEXT,
    assigned_to INT REFERENCES users_profiles(user_id),
    due_date TIMESTAMP,
    completion_percentage INT,
    priority_level INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    is_milestone BOOLEAN DEFAULT FALSE,
    estimated_cost NUMERIC(12, 2),
    resource_notes TEXT,
    complexity_score INT,
    qa_required BOOLEAN DEFAULT TRUE,
    tags VARCHAR(500),
    version_label VARCHAR(50)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO manager_user;
GRANT SELECT ON TABLE users_profiles TO manager_user;
GRANT SELECT ON TABLE company_departments TO manager_user;

GRANT SELECT ON TABLE projects TO analyst_user;
GRANT SELECT ON TABLE project_tasks TO analyst_user;
GRANT SELECT ON TABLE project_members TO analyst_user;

ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN approval_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN owner_group VARCHAR(100);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_visibility BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN encryption_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN floor_number INT;
ALTER TABLE company_departments ADD COLUMN parent_dept_id INT;
ALTER TABLE company_departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE company_departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN ip_address_whitelist VARCHAR(1000);
ALTER TABLE users_profiles ADD COLUMN session_timeout_minutes INT;
ALTER TABLE users_profiles ADD COLUMN notification_preference VARCHAR(50);
ALTER TABLE project_members ADD COLUMN performance_rating INT;
ALTER TABLE project_members ADD COLUMN last_review_date DATE;
ALTER TABLE project_members ADD COLUMN reporting_manager_id INT;
ALTER TABLE project_members ADD COLUMN access_level_bits INT;
ALTER TABLE project_members ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN feedback_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE project_tasks ADD COLUMN ticket_system_link VARCHAR(255);
ALTER TABLE projects ADD COLUMN slack_channel_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN confluence_space_key VARCHAR(50);
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(20);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN backup_manager_id INT;
ALTER TABLE company_departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN security_zone VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN primary_contact_extension VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN skype_handle VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN office_phone VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE users_profiles ADD COLUMN hire_date DATE;
ALTER TABLE users_profiles ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN task_load_balance INT;
ALTER TABLE project_members ADD COLUMN weekly_availability_hours INT;
ALTER TABLE project_members ADD COLUMN emergency_availability BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN training_requirements TEXT;
ALTER TABLE project_members ADD COLUMN certifications_held VARCHAR(500);