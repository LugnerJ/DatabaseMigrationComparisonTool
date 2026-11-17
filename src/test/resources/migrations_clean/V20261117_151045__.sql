DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS application_settings;
DROP TABLE IF EXISTS system_parameters;
DROP TABLE IF EXISTS access_logs;
DROP TABLE IF EXISTS vendor_contracts;
DROP TABLE IF EXISTS vendor_contacts;
DROP TABLE IF EXISTS vendors;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reporter;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255)
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    role VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    is_locked BOOLEAN DEFAULT FALSE,
    phone_number VARCHAR(20),
    address TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority INTEGER,
    tags TEXT[]
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_description TEXT
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_name VARCHAR(100),
    performed_by INTEGER REFERENCES users(id),
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE TABLE application_settings (
    id SERIAL PRIMARY KEY,
    config_key VARCHAR(100) UNIQUE NOT NULL,
    config_value TEXT,
    last_updated_by INTEGER REFERENCES users(id)
);
CREATE TABLE vendors (
    id SERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    registration_number VARCHAR(100),
    contact_email VARCHAR(255)
);
CREATE TABLE vendor_contacts (
    id SERIAL PRIMARY KEY,
    vendor_id INTEGER REFERENCES vendors(id),
    full_name VARCHAR(255),
    phone VARCHAR(50)
);
CREATE TABLE vendor_contracts (
    id SERIAL PRIMARY KEY,
    vendor_id INTEGER REFERENCES vendors(id),
    contract_start DATE,
    contract_end DATE,
    amount NUMERIC(15, 2)
);
CREATE TABLE system_parameters (
    id SERIAL PRIMARY KEY,
    param_name VARCHAR(100),
    param_value TEXT
);
CREATE TABLE access_logs (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    ip_address VARCHAR(45),
    access_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reporter;
ALTER TABLE users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE users ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN location_floor INTEGER;
ALTER TABLE departments ADD COLUMN office_room VARCHAR(50);
ALTER TABLE vendors ADD COLUMN website_url TEXT;
ALTER TABLE vendors ADD COLUMN country_origin VARCHAR(100);
ALTER TABLE vendor_contracts ADD COLUMN is_renewed BOOLEAN DEFAULT FALSE;
ALTER TABLE vendor_contracts ADD COLUMN penalty_clause TEXT;
ALTER TABLE audit_logs ADD COLUMN ip_source VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE application_settings ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE application_settings ADD COLUMN environment_tag VARCHAR(50);
ALTER TABLE system_parameters ADD COLUMN sensitivity_level INTEGER;
ALTER TABLE system_parameters ADD COLUMN validation_regex TEXT;
ALTER TABLE access_logs ADD COLUMN user_agent TEXT;
ALTER TABLE access_logs ADD COLUMN is_success BOOLEAN;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN skill_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE users ADD COLUMN external_id VARCHAR(100);
ALTER TABLE users ADD COLUMN job_title VARCHAR(150);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(id);
ALTER TABLE tasks ADD COLUMN blockers_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN budget_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_number VARCHAR(30);
ALTER TABLE vendors ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE vendors ADD COLUMN credit_limit NUMERIC(15, 2);
ALTER TABLE vendor_contacts ADD COLUMN job_role VARCHAR(100);
ALTER TABLE vendor_contacts ADD COLUMN linkedin_profile TEXT;
ALTER TABLE vendor_contracts ADD COLUMN renewal_date DATE;
ALTER TABLE vendor_contracts ADD COLUMN currency_code CHAR(3);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(50);
ALTER TABLE application_settings ADD COLUMN default_value TEXT;
ALTER TABLE application_settings ADD COLUMN deprecated_date DATE;
ALTER TABLE system_parameters ADD COLUMN category_type VARCHAR(50);
ALTER TABLE system_parameters ADD COLUMN max_value_threshold NUMERIC(15, 2);
ALTER TABLE access_logs ADD COLUMN session_duration_seconds INTEGER;
ALTER TABLE access_logs ADD COLUMN target_url TEXT;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER REFERENCES task_comments(id);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(20)