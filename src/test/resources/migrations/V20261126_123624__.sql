DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_users;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS security_logs;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    account_status VARCHAR(50),
    department_ref INTEGER REFERENCES departments(department_id),
    last_login_timestamp TIMESTAMP
);

CREATE TABLE users_profiles (
    profile_id INTEGER PRIMARY KEY,
    user_ref INTEGER UNIQUE REFERENCES system_users(user_id),
    bio_text TEXT,
    date_of_birth DATE,
    years_of_experience INTEGER,
    certification_level VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    estimated_end_date DATE,
    status_code VARCHAR(20),
    manager_id INTEGER REFERENCES system_users(user_id)
);

CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_ref INTEGER REFERENCES projects(project_id),
    user_ref INTEGER REFERENCES system_users(user_id),
    role_description VARCHAR(100),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_ref INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER,
    assigned_user_id INTEGER REFERENCES system_users(user_id),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_ref INTEGER REFERENCES project_tasks(task_id),
    author_user_id INTEGER REFERENCES system_users(user_id),
    comment_body TEXT,
    posted_at TIMESTAMP
);

CREATE TABLE security_logs (
    log_id INTEGER PRIMARY KEY,
    event_type VARCHAR(100),
    affected_user_id INTEGER,
    ip_address VARCHAR(45),
    severity_rank INTEGER,
    details_text TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES system_users(user_id),
    department_id INTEGER REFERENCES departments(department_id),
    allocation_percentage FLOAT,
    start_date DATE,
    end_date DATE
);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO system_users VALUES (101, 'admin_user', 'admin@corp.com', 'ACTIVE', 1, CURRENT_TIMESTAMP);
INSERT INTO system_users VALUES (102, 'dev_user', 'dev@corp.com', 'ACTIVE', 1, CURRENT_TIMESTAMP);
INSERT INTO system_users VALUES (103, 'hr_user', 'hr@corp.com', 'ACTIVE', 3, CURRENT_TIMESTAMP);
INSERT INTO projects VALUES (501, 'Migration Project', '2023-01-01', '2024-01-01', 'ONGOING', 101);
INSERT INTO projects VALUES (502, 'Security Audit', '2023-06-01', '2023-12-31', 'PLANNED', 101);
INSERT INTO project_tasks VALUES (901, 501, 'Database Schema Setup', 1, 102, '2023-07-01 12:00:00');
INSERT INTO task_comments VALUES (1001, 901, 102, 'Initial schema design complete', CURRENT_TIMESTAMP);

DROP USER IF EXISTS service_app;
DROP USER IF EXISTS auditor_bot;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_bot WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON system_users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT ON security_logs TO auditor_bot;
GRANT SELECT ON projects TO auditor_bot;

ALTER TABLE system_users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE projects ADD COLUMN urgency_rating INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(18, 2) DEFAULT 0.00;
ALTER TABLE task_comments ADD COLUMN visibility_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE security_logs ADD COLUMN log_metadata TEXT;
ALTER TABLE project_members ADD COLUMN hours_logged FLOAT DEFAULT 0.0;
ALTER TABLE system_users ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN owner_team_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE system_users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE security_logs ADD COLUMN source_module VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN role_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE system_users ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN access_scope VARCHAR(50) DEFAULT 'INTERNAL';
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE security_logs ADD COLUMN process_id INTEGER;
ALTER TABLE system_users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN encryption_token VARCHAR(255);
ALTER TABLE project_members ADD COLUMN access_expiry_date DATE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_manager_id INTEGER;
ALTER TABLE security_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'light';
ALTER TABLE project_assignments ADD COLUMN manager_approval_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_timestamp TIMESTAMP;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN completion_percentage FLOAT DEFAULT 0.0;
ALTER TABLE project_tasks ADD COLUMN feature_flag_id VARCHAR(50);
ALTER TABLE security_logs ADD COLUMN application_version VARCHAR(20);
ALTER TABLE system_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_logo_path VARCHAR(255);
ALTER TABLE project_members ADD COLUMN project_role_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sender_ip_address VARCHAR(45);
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE system_users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_score INTEGER;
ALTER TABLE projects ADD COLUMN priority_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE security_logs ADD COLUMN system_error_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN contract_id INTEGER;
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE system_users ADD COLUMN account_expiry_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN client_identifier VARCHAR(100)