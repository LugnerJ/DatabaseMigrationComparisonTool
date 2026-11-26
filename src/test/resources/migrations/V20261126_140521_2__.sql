DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS db_user_alpha;
DROP ROLE IF EXISTS db_user_beta;

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER db_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER db_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO db_user_alpha;
GRANT developer_role TO db_user_beta;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    bio TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    owner_id INT REFERENCES user_profiles(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES user_profiles(id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INT,
    due_date DATE,
    assigned_to INT REFERENCES user_profiles(id),
    completion_percentage INT DEFAULT 0
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON user_profiles TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Design', 'San Francisco', 250000.00);

INSERT INTO user_profiles (username, email, department_id, bio) VALUES ('alice_dev', 'alice@example.com', 1, 'Senior Software Engineer');
INSERT INTO user_profiles (username, email, department_id, bio) VALUES ('bob_mgr', 'bob@example.com', 1, 'Project Manager');

INSERT INTO projects (name, description, start_date, end_date, owner_id, status) 
VALUES ('Database Migration', 'Migrate production database', '2023-01-01', '2023-12-31', 2, 'in-progress');

INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Manager');

INSERT INTO project_tasks (project_id, title, priority, due_date, assigned_to, completion_percentage) 
VALUES (1, 'Schema Design', 1, '2023-02-01', 1, 100);

INSERT INTO project_tasks (project_id, title, priority, due_date, assigned_to, completion_percentage) 
VALUES (1, 'User Table Creation', 1, '2023-02-15', 1, 50);

INSERT INTO project_tasks (project_id, title, priority, due_date, assigned_to, completion_percentage) 
VALUES (1, 'Role Definition', 2, '2023-03-01', 2, 20);

ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN internal_id UUID DEFAULT gen_random_uuid();
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN hours_allocated INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 3;
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255)[];
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20) DEFAULT 'private';
ALTER TABLE project_tasks ADD COLUMN effort_estimate INT;
ALTER TABLE user_profiles ADD COLUMN login_attempts INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN fiscal_year INT DEFAULT 2024;
ALTER TABLE project_members ADD COLUMN access_level INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN created_by INT;
ALTER TABLE project_tasks ADD COLUMN dependency_id INT REFERENCES project_tasks(id);
ALTER TABLE user_profiles ADD COLUMN profile_picture_url TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_members ADD COLUMN vacation_days_used INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_department_id INT REFERENCES departments(id);
ALTER TABLE project_members ADD COLUMN project_lead_id INT;
ALTER TABLE projects ADD COLUMN review_date DATE;
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN last_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN office_number VARCHAR(10);
ALTER TABLE project_members ADD COLUMN assigned_department_id INT REFERENCES departments(id);
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE user_profiles ADD COLUMN subscription_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE project_members ADD COLUMN performance_rating INT;
ALTER TABLE projects ADD COLUMN milestone_count INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN reference_link TEXT;
ALTER TABLE user_profiles ADD COLUMN account_locked_until TIMESTAMP;
ALTER TABLE departments ADD COLUMN energy_rating INT;
ALTER TABLE project_members ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN blocking_task_id INT;
ALTER TABLE user_profiles ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN security_level INT DEFAULT 1;
ALTER TABLE project_members ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN subtask_count INT DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN reporting_line_id INT;
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;
ALTER TABLE project_tasks ADD COLUMN audit_trail_log TEXT;
ALTER TABLE user_profiles ADD COLUMN security_question VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE project_members ADD COLUMN training_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE user_profiles ADD COLUMN security_answer VARCHAR(255);
ALTER TABLE departments ADD COLUMN parking_zone VARCHAR(10);
ALTER TABLE project_members ADD COLUMN performance_review_date DATE;
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE project_tasks ADD COLUMN review_requested BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN last_password_change TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN cleaning_service_provider VARCHAR(100);
ALTER TABLE project_members ADD COLUMN project_bonus_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT REFERENCES user_profiles(id);
ALTER TABLE user_profiles ADD COLUMN backup_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN wifi_ssid VARCHAR(50);
ALTER TABLE project_members ADD COLUMN overtime_hours_reported INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN quality_score INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN feedback_score INT;
ALTER TABLE user_profiles ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'light';
ALTER TABLE departments ADD COLUMN printer_ip VARCHAR(20);
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN closure_date DATE;
ALTER TABLE user_profiles ADD COLUMN recovery_code VARCHAR(255);
ALTER TABLE departments ADD COLUMN safety_officer_id INT REFERENCES user_profiles(id);
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN encryption_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN template_id INT;
ALTER TABLE user_profiles ADD COLUMN api_key_hash VARCHAR(255);
ALTER TABLE departments ADD COLUMN maintenance_day VARCHAR(20);
ALTER TABLE project_members ADD COLUMN skill_tags VARCHAR(255)[];
ALTER TABLE projects ADD COLUMN isolation_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN execution_time_ms BIGINT;
ALTER TABLE user_profiles ADD COLUMN geo_location VARCHAR(50);
ALTER TABLE departments ADD COLUMN fire_safety_check_date DATE;
ALTER TABLE project_members ADD COLUMN task_load_balance INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN geo_fencing_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN archived_on TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN ip_whitelist VARCHAR(255)[];
ALTER TABLE departments ADD COLUMN waste_management_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN project_contribution_score INT;
ALTER TABLE projects ADD COLUMN retention_policy VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_modifier INT;
ALTER TABLE user_profiles ADD COLUMN session_timeout_seconds INT DEFAULT 3600;
ALTER TABLE departments ADD COLUMN door_access_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN assigned_desk_id INT;
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN validation_result BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN session_token_hash VARCHAR(255);
ALTER TABLE departments ADD COLUMN alarm_zone VARCHAR(10);
ALTER TABLE project_members ADD COLUMN performance_bonus_amount NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE user_profiles ADD COLUMN password_hint VARCHAR(255)