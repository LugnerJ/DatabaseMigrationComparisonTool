DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS base_users;
DROP USER IF EXISTS application_svc;
DROP USER IF EXISTS reporting_analyst;

CREATE TABLE base_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_attempts INTEGER DEFAULT 0,
    account_locked BOOLEAN DEFAULT FALSE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    date_of_birth DATE,
    bio TEXT,
    preferred_language VARCHAR(10),
    timezone VARCHAR(50),
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES base_users(user_id)
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(150) NOT NULL,
    manager_id INTEGER,
    budget_allocated NUMERIC(15, 2),
    location_code VARCHAR(10),
    headcount_limit INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER NOT NULL,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    CONSTRAINT fk_dept FOREIGN KEY (dept_id) REFERENCES company_departments(dept_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    assigned_user_id INTEGER,
    task_description TEXT,
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0,
    is_blocked BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_assigned FOREIGN KEY (assigned_user_id) REFERENCES base_users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role_description VARCHAR(100),
    joined_date DATE,
    CONSTRAINT fk_pm_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_pm_user FOREIGN KEY (user_id) REFERENCES base_users(user_id)
);

CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(20),
    changed_by_user VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    previous_value TEXT,
    new_value TEXT
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    log_message TEXT,
    event_origin VARCHAR(100),
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    error_code INTEGER,
    stack_trace TEXT
);

CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON base_users TO application_svc;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO application_svc;
GRANT SELECT, INSERT, UPDATE ON projects TO application_svc;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_svc;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_svc;
GRANT INSERT ON system_logs TO application_svc;
GRANT INSERT ON audit_trails TO application_svc;

GRANT SELECT ON base_users TO reporting_analyst;
GRANT SELECT ON user_profiles TO reporting_analyst;
GRANT SELECT ON company_departments TO reporting_analyst;
GRANT SELECT ON projects TO reporting_analyst;
GRANT SELECT ON project_tasks TO reporting_analyst;
GRANT SELECT ON project_members TO reporting_analyst;
GRANT SELECT ON audit_trails TO reporting_analyst;

ALTER TABLE base_users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE base_users ADD COLUMN IF NOT EXISTS address_line1 VARCHAR(255);
ALTER TABLE base_users ADD COLUMN IF NOT EXISTS city VARCHAR(100);
ALTER TABLE base_users ADD COLUMN IF NOT EXISTS zip_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_score INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS phase_description TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependencies_list TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS qa_signoff_date TIMESTAMP;
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS user_agent TEXT;
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS request_ip VARCHAR(45);
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS session_id VARCHAR(128);
ALTER TABLE audit_trails ADD COLUMN IF NOT EXISTS workstation_id VARCHAR(100);
ALTER TABLE audit_trails ADD COLUMN IF NOT EXISTS transaction_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS social_security_token VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN IF NOT EXISTS fiscal_year_start INTEGER;
ALTER TABLE company_departments ADD COLUMN IF NOT EXISTS region_name VARCHAR(100);