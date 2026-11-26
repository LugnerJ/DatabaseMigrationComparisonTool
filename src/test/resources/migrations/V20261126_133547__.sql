DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_roles;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_configurations;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS access_tokens;
DROP TABLE IF EXISTS notification_queues;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS guest_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget_limit NUMERIC(15, 2)
);

CREATE TABLE company_roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    access_level INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_profiles (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    role_id INTEGER REFERENCES company_roles(role_id),
    hiring_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employee_profiles(employee_id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_profiles(employee_id),
    assigned_role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER DEFAULT 3,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    entity_name VARCHAR(100),
    performed_by VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_configurations (
    config_id SERIAL PRIMARY KEY,
    key_name VARCHAR(255) UNIQUE,
    value_text VARCHAR(1024),
    last_modified TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_sessions (
    session_id SERIAL PRIMARY KEY,
    user_email VARCHAR(255),
    login_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);

CREATE TABLE access_tokens (
    token_id SERIAL PRIMARY KEY,
    token_value TEXT,
    issued_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE notification_queues (
    queue_id SERIAL PRIMARY KEY,
    recipient VARCHAR(255),
    message_body TEXT,
    retry_count INTEGER DEFAULT 0,
    status VARCHAR(20) DEFAULT 'pending'
);

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER guest_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_admin;
GRANT SELECT ON departments, company_roles, projects TO guest_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE system_configurations ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE user_sessions ADD COLUMN device_info VARCHAR(255);
ALTER TABLE access_tokens ADD COLUMN revoked BOOLEAN DEFAULT FALSE;
ALTER TABLE notification_queues ADD COLUMN delivery_channel VARCHAR(50);
ALTER TABLE company_roles ADD COLUMN permissions_mask VARCHAR(255);

INSERT INTO departments (name, budget_limit, internal_code) VALUES ('Engineering', 500000.00, 'ENG-001');
INSERT INTO departments (name, budget_limit, internal_code) VALUES ('Marketing', 250000.00, 'MKT-002');
INSERT INTO company_roles (role_name, access_level, permissions_mask) VALUES ('Admin', 10, 'ALL');
INSERT INTO company_roles (role_name, access_level, permissions_mask) VALUES ('Editor', 5, 'READ_WRITE');
INSERT INTO system_configurations (key_name, value_text) VALUES ('MAINTENANCE_MODE', 'FALSE');
INSERT INTO system_configurations (key_name, value_text) VALUES ('SESSION_TIMEOUT', '3600');
INSERT INTO notification_queues (recipient, message_body, delivery_channel) VALUES ('system@local', 'Init', 'EMAIL');
INSERT INTO audit_logs (event_type, entity_name, performed_by, severity_level) VALUES ('BOOTSTRAP', 'SYSTEM', 'ROOT', 'INFO');
INSERT INTO user_sessions (user_email, ip_address, device_info) VALUES ('admin@corp.com', '127.0.0.1', 'LocalServer');
INSERT INTO access_tokens (token_value, expires_at) VALUES ('secret_init_token', CURRENT_TIMESTAMP + INTERVAL '1 day');