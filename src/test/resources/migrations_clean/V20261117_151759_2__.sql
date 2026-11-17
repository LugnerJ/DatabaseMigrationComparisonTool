DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_configs;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS role_permissions;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS service_account;
DROP USER IF EXISTS reporting_user;

CREATE TABLE organizations (
    org_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    established_date DATE,
    contact_email VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    tax_id VARCHAR(50),
    headquarters_city VARCHAR(100),
    employee_count INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    manager_name VARCHAR(255),
    cost_center_code VARCHAR(20),
    department_type VARCHAR(50),
    is_operational BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    job_title VARCHAR(100),
    salary INTEGER,
    status VARCHAR(50),
    department_head_id INTEGER,
    work_phone VARCHAR(20),
    personal_email VARCHAR(255),
    office_building VARCHAR(50),
    office_room_number VARCHAR(20),
    is_remote BOOLEAN DEFAULT FALSE,
    years_of_experience INTEGER,
    certifications VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    priority_level VARCHAR(20),
    manager_emp_id INTEGER,
    client_name VARCHAR(255),
    project_status VARCHAR(50),
    notes TEXT,
    is_billable BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(50),
    risk_assessment_score INTEGER,
    phase_count INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to_emp_id INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    completion_percentage INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority INTEGER,
    task_description TEXT,
    dependency_task_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    target_table VARCHAR(100),
    target_id INTEGER,
    changed_by_user VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT,
    ip_address VARCHAR(45),
    user_agent VARCHAR(500),
    session_id VARCHAR(100),
    operation_type VARCHAR(50)
);

CREATE TABLE roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(50) UNIQUE NOT NULL,
    role_description VARCHAR(255),
    is_system_role BOOLEAN DEFAULT FALSE,
    can_delete_data BOOLEAN DEFAULT FALSE,
    access_level_integer INTEGER
);

CREATE TABLE role_permissions (
    permission_id INTEGER PRIMARY KEY,
    role_id INTEGER REFERENCES roles(role_id),
    permission_name VARCHAR(100),
    scope VARCHAR(50),
    is_granted BOOLEAN DEFAULT TRUE,
    effective_date DATE
);

CREATE TABLE system_configs (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(500),
    last_updated_by VARCHAR(100),
    is_read_only BOOLEAN DEFAULT FALSE
);

CREATE TABLE user_sessions (
    session_id VARCHAR(100) PRIMARY KEY,
    user_identifier VARCHAR(100),
    login_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_activity TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    browser_type VARCHAR(100),
    os_version VARCHAR(100)
);

CREATE USER service_account WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON organizations TO reporting_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_account;
GRANT SELECT, INSERT ON audit_logs TO service_account;
GRANT SELECT ON roles TO reporting_user;
GRANT SELECT ON role_permissions TO reporting_user;

ALTER TABLE organizations ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_tier VARCHAR(20);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE roles ADD COLUMN created_by_admin VARCHAR(100);
ALTER TABLE role_permissions ADD COLUMN granted_by VARCHAR(100);
ALTER TABLE system_configs ADD COLUMN environment_scope VARCHAR(20);
ALTER TABLE user_sessions ADD COLUMN device_type VARCHAR(50);

INSERT INTO system_configs (config_key, config_value, environment_scope) VALUES ('MAX_RECORDS_PER_QUERY', '5000', 'PRODUCTION');
INSERT INTO system_configs (config_key, config_value, environment_scope) VALUES ('ENABLE_AUDIT_LOGGING', 'TRUE', 'PRODUCTION');
INSERT INTO system_configs (config_key, config_value, environment_scope) VALUES ('DATA_RETENTION_DAYS', '90', 'PRODUCTION');
INSERT INTO system_configs (config_key, config_value, environment_scope) VALUES ('API_TIMEOUT_MS', '30000', 'PRODUCTION');
INSERT INTO system_configs (config_key, config_value, environment_scope) VALUES ('ENABLE_EMAIL_NOTIFICATIONS', 'FALSE', 'PRODUCTION');
INSERT INTO system_configs (config_key, config_value, environment_scope) VALUES ('DEFAULT_LANGUAGE', 'en_US', 'PRODUCTION');
INSERT INTO system_configs (config_key, config_value, environment_scope) VALUES ('CACHE_TTL', '3600', 'PRODUCTION');
INSERT INTO system_configs (config_key, config_value, environment_scope) VALUES ('MAX_LOGIN_ATTEMPTS', '5', 'PRODUCTION');
INSERT INTO system_configs (config_key, config_value, environment_scope) VALUES ('MAINTENANCE_WINDOW', '02:00-04:00', 'PRODUCTION');
INSERT INTO system_configs (config_key, config_value, environment_scope) VALUES ('ENABLE_AUTO_SCALING', 'TRUE', 'PRODUCTION');

INSERT INTO roles (role_id, role_name, access_level_integer) VALUES (1, 'ADMIN', 100);
INSERT INTO roles (role_id, role_name, access_level_integer) VALUES (2, 'EDITOR', 50);
INSERT INTO roles (role_id, role_name, access_level_integer) VALUES (3, 'VIEWER', 10);

INSERT INTO role_permissions (permission_id, role_id, permission_name, scope) VALUES (1, 1, 'READ_ALL', 'GLOBAL');
INSERT INTO role_permissions (permission_id, role_id, permission_name, scope) VALUES (2, 1, 'WRITE_ALL', 'GLOBAL');
INSERT INTO role_permissions (permission_id, role_id, permission_name, scope) VALUES (3, 2, 'READ_ALL', 'DEPARTMENT');
INSERT INTO role_permissions (permission_id, role_id, permission_name, scope) VALUES (4, 2, 'WRITE_PROJECT', 'DEPARTMENT');
INSERT INTO role_permissions (permission_id, role_id, permission_name, scope) VALUES (5, 3, 'READ_PUBLIC', 'ORGANIZATION');

INSERT INTO organizations (org_id, name, industry, contact_email) VALUES (1, 'Acme Corp', 'Manufacturing', 'contact@acme.com');
INSERT INTO departments (dept_id, org_id, name, budget) VALUES (1, 1, 'IT Support', 500000);
INSERT INTO departments (dept_id, org_id, name, budget) VALUES (2, 1, 'Human Resources', 250000);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email) VALUES (1, 1, 'John', 'Doe', 'john.doe@acme.com');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email) VALUES (2, 1, 'Jane', 'Smith', 'jane.smith@acme.com');
INSERT INTO projects (project_id, dept_id, title, budget_allocated) VALUES (1, 1, 'Legacy Migration', 100000);
INSERT INTO projects (project_id, dept_id, title, budget_allocated) VALUES (2, 2, 'Company Retreat', 50000);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to_emp_id) VALUES (1, 1, 'DB Setup', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to_emp_id) VALUES (2, 1, 'Data Import', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to_emp_id) VALUES (3, 2, 'Venue Selection', 1);