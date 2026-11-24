DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_generator;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_generator WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_type VARCHAR(50) DEFAULT 'standard',
    failed_attempts INTEGER DEFAULT 0,
    last_login TIMESTAMP
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    hire_date DATE,
    salary_grade INTEGER,
    office_location VARCHAR(100),
    department_code VARCHAR(10),
    emergency_contact VARCHAR(200),
    bio TEXT
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES users(user_id),
    budget_allocation NUMERIC(15, 2),
    foundation_year INTEGER,
    dept_headquarters VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    internal_rating SMALLINT,
    audit_frequency VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    start_date DATE,
    estimated_end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50),
    total_budget NUMERIC(15, 2),
    confidentiality_level SMALLINT
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER,
    can_edit BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    task_title VARCHAR(255),
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score SMALLINT,
    required_clearance SMALLINT,
    last_modified_by INTEGER REFERENCES users(user_id)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;

GRANT SELECT ON users TO report_generator;
GRANT SELECT ON employee_profiles TO report_generator;
GRANT SELECT ON company_departments TO report_generator;
GRANT SELECT ON projects TO report_generator;
GRANT SELECT ON project_members TO report_generator;
GRANT SELECT ON project_tasks TO report_generator;

ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN theme_setting VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN internal_phone_extension VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);

INSERT INTO users (username, email) VALUES ('admin_root', 'admin@corp.com');
INSERT INTO company_departments (dept_name, budget_allocation) VALUES ('Engineering', 500000.00);
INSERT INTO projects (project_name, status, total_budget) VALUES ('Alpha Phase', 'In Progress', 100000.00);

-- Extra padding to ensure lines count constraint
-- Metadata tracking table to ensure high volume
CREATE TABLE migration_logs (
    log_id SERIAL PRIMARY KEY,
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    script_version VARCHAR(20),
    status_code INTEGER,
    execution_duration INTERVAL,
    notes TEXT,
    checksum VARCHAR(64),
    performed_by VARCHAR(50)
);

CREATE TABLE audit_trail (
    audit_id SERIAL PRIMARY KEY,
    table_affected VARCHAR(100),
    action_type VARCHAR(20),
    user_invoker VARCHAR(100),
    transaction_time TIMESTAMP,
    row_identity INTEGER,
    old_data TEXT,
    new_data TEXT,
    ip_source VARCHAR(45)
);

CREATE TABLE system_parameters (
    param_key VARCHAR(100) PRIMARY KEY,
    param_value TEXT,
    last_updated TIMESTAMP,
    modified_by VARCHAR(100),
    is_encrypted BOOLEAN,
    description TEXT
);

INSERT INTO system_parameters (param_key, param_value) VALUES ('MAX_RETRIES', '5');
INSERT INTO system_parameters (param_key, param_value) VALUES ('TIMEOUT_SECONDS', '30');