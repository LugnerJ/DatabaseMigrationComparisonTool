DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS system_audit_trails;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS data_entry_clerk;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS report_viewer;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location_code VARCHAR(50),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(50),
    last_login TIMESTAMP
);

CREATE TABLE user_sessions (
    session_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    ip_address VARCHAR(45),
    login_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    logout_time TIMESTAMP
);

CREATE TABLE system_audit_trails (
    audit_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    actor_id INTEGER REFERENCES users(id),
    table_name VARCHAR(100),
    old_value TEXT,
    new_value TEXT,
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory_logs (
    log_id SERIAL PRIMARY KEY,
    sku VARCHAR(100),
    quantity_delta INTEGER,
    reason TEXT,
    processed_by INTEGER REFERENCES users(id),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(id),
    resource_name VARCHAR(255),
    status VARCHAR(50),
    assigned_date DATE
);

CREATE TABLE employee_projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    deadline DATE,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES employee_projects(project_id),
    employee_id INTEGER REFERENCES users(id),
    role_description TEXT,
    allocated_hours INTEGER,
    start_date DATE
);

CREATE ROLE analyst_role;
CREATE ROLE data_entry_clerk;

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
GRANT SELECT, INSERT, UPDATE ON users, user_sessions, system_audit_trails TO analyst_role;
GRANT SELECT, INSERT ON inventory_logs, project_assignments TO data_entry_clerk;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE users ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE users ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN failed_login_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);

ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE departments ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE departments ADD COLUMN city VARCHAR(100);
ALTER TABLE departments ADD COLUMN state VARCHAR(100);
ALTER TABLE departments ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN country VARCHAR(100);

ALTER TABLE system_audit_trails ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE system_audit_trails ADD COLUMN client_browser VARCHAR(255);
ALTER TABLE system_audit_trails ADD COLUMN transaction_id UUID;
ALTER TABLE system_audit_trails ADD COLUMN request_id VARCHAR(100);
ALTER TABLE system_audit_trails ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE system_audit_trails ADD COLUMN raw_payload TEXT;
ALTER TABLE system_audit_trails ADD COLUMN stack_trace TEXT;
ALTER TABLE system_audit_trails ADD COLUMN affected_rows INTEGER;
ALTER TABLE system_audit_trails ADD COLUMN is_resolved BOOLEAN DEFAULT FALSE;
ALTER TABLE system_audit_trails ADD COLUMN resolution_notes TEXT;

ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN milestone_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN manager_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE project_assignments ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN archived_at TIMESTAMP;