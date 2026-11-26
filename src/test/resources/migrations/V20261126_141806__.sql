DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_meta;
DROP TABLE IF EXISTS log_entries;
DROP TABLE IF EXISTS audit_trail;
DROP TABLE IF EXISTS settings;
DROP TABLE IF EXISTS api_keys;
DROP TABLE IF EXISTS user_roles;
DROP TABLE IF EXISTS permissions;
DROP TABLE IF EXISTS app_users;

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'verified',
    bio TEXT,
    profile_picture_url VARCHAR(500),
    preferred_language VARCHAR(10) DEFAULT 'en',
    timezone VARCHAR(50) DEFAULT 'UTC',
    login_attempts INT DEFAULT 0
);

CREATE TABLE permissions (
    permission_id SERIAL PRIMARY KEY,
    permission_name VARCHAR(50) UNIQUE NOT NULL,
    description TEXT
);

CREATE TABLE user_roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) UNIQUE NOT NULL,
    permission_id INT REFERENCES permissions(permission_id),
    priority_level INT DEFAULT 0
);

CREATE TABLE api_keys (
    key_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES app_users(user_id),
    key_hash VARCHAR(255) NOT NULL,
    expires_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    scope VARCHAR(100)
);

CREATE TABLE settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value VARCHAR(255),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    environment VARCHAR(20)
);

CREATE TABLE audit_trail (
    event_id SERIAL PRIMARY KEY,
    user_id INT,
    action_type VARCHAR(50),
    entity_name VARCHAR(100),
    entity_id INT,
    change_payload TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);

CREATE TABLE log_entries (
    log_id SERIAL PRIMARY KEY,
    severity VARCHAR(20),
    message TEXT,
    source_module VARCHAR(100),
    recorded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_meta (
    meta_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255),
    registration_date DATE,
    tax_identifier VARCHAR(50),
    headquarters_address TEXT,
    contact_email VARCHAR(255),
    website_url VARCHAR(500)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(20),
    budget NUMERIC(15, 2),
    manager_id INT
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(15, 2),
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    employment_type VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50),
    priority_rating INT,
    client_name VARCHAR(255)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_in_project VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INT REFERENCES employees(emp_id),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    complexity_score INT
);

DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;

CREATE ROLE app_reader WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;

ALTER TABLE app_users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS performance_rating INT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS cost_center VARCHAR(50);
ALTER TABLE settings ADD COLUMN IF NOT EXISTS read_only BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_trail ADD COLUMN IF NOT EXISTS session_id VARCHAR(100);
ALTER TABLE api_keys ADD COLUMN IF NOT EXISTS is_revoked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_description TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS contribution_percentage INT;
ALTER TABLE log_entries ADD COLUMN IF NOT EXISTS stack_trace TEXT;