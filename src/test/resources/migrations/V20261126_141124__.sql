DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS configurations;
DROP TABLE IF EXISTS metadata;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS system_health;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(12, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    office_code VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    phone_number VARCHAR(20),
    status VARCHAR(20),
    address_line1 VARCHAR(100),
    city VARCHAR(50),
    postal_code VARCHAR(15),
    country VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    status VARCHAR(20),
    priority INTEGER,
    department_id INTEGER REFERENCES departments(dept_id),
    project_lead_id INTEGER REFERENCES employees(emp_id),
    category VARCHAR(50),
    tags TEXT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    task_name VARCHAR(100),
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    progress_percentage INTEGER,
    notes TEXT,
    difficulty_level INTEGER,
    is_milestone BOOLEAN,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    visibility_level VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    allocation_start DATE,
    allocation_end DATE,
    is_primary BOOLEAN
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    target_table VARCHAR(50),
    target_id INTEGER,
    actor VARCHAR(50),
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    severity_level VARCHAR(20),
    details TEXT
);

CREATE TABLE configurations (
    config_key VARCHAR(50) PRIMARY KEY,
    config_value TEXT,
    description TEXT,
    updated_by VARCHAR(50),
    last_modified TIMESTAMP
);

CREATE TABLE metadata (
    meta_id SERIAL PRIMARY KEY,
    record_type VARCHAR(50),
    data_format VARCHAR(20),
    version_number INTEGER,
    schema_ref VARCHAR(100),
    is_validated BOOLEAN
);

CREATE TABLE user_sessions (
    session_id VARCHAR(255) PRIMARY KEY,
    user_identifier VARCHAR(100),
    start_time TIMESTAMP,
    expiry_time TIMESTAMP,
    device_info TEXT,
    is_revoked BOOLEAN
);

CREATE TABLE system_health (
    check_id SERIAL PRIMARY KEY,
    component_name VARCHAR(100),
    status_code INTEGER,
    latency_ms INTEGER,
    error_count INTEGER,
    last_check TIMESTAMP
);

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT, INSERT ON audit_logs TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE tasks ADD COLUMN created_by VARCHAR(50);
ALTER TABLE departments ADD COLUMN division_code VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(255);
ALTER TABLE configurations ADD COLUMN is_encrypted BOOLEAN;
ALTER TABLE metadata ADD COLUMN created_at TIMESTAMP;
ALTER TABLE user_sessions ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE system_health ADD COLUMN host_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN confidentiality_level INTEGER;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN workload_factor NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE configurations ADD COLUMN category VARCHAR(50);
ALTER TABLE metadata ADD COLUMN origin_source VARCHAR(100);
ALTER TABLE user_sessions ADD COLUMN browser_agent TEXT;
ALTER TABLE system_health ADD COLUMN uptime_seconds BIGINT;