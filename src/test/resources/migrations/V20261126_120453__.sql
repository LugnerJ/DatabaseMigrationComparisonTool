DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS logs;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS resource_usage;
DROP ROLE IF EXISTS service_app;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE service_app WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    org_id INTEGER PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    tax_identifier VARCHAR(100)
);

CREATE TABLE company_departments (
    dept_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    dept_name VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    location_code VARCHAR(10)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE,
    full_name VARCHAR(255),
    email VARCHAR(255),
    hire_date DATE,
    dept_id INTEGER REFERENCES company_departments(dept_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    severity_level VARCHAR(20),
    log_message TEXT,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_trails (
    trail_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_performed VARCHAR(50),
    changed_by VARCHAR(100),
    change_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE resource_usage (
    usage_id SERIAL PRIMARY KEY,
    resource_name VARCHAR(200),
    usage_count INTEGER,
    last_accessed TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE projects ADD COLUMN status_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN region_id INTEGER;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_clearance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN backup_enabled BOOLEAN DEFAULT TRUE;

ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE user_profiles ADD COLUMN office_building VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN has_security_token BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN authentication_method VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN last_login TIMESTAMP;

ALTER TABLE company_departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN regional_office_id INTEGER;
ALTER TABLE company_departments ADD COLUMN operational_cost_center VARCHAR(20);

ALTER TABLE logs ADD COLUMN client_ip VARCHAR(45);
ALTER TABLE logs ADD COLUMN application_version VARCHAR(20);
ALTER TABLE logs ADD COLUMN environment_type VARCHAR(20);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO organizations (org_id, org_name, tax_identifier) VALUES (1, 'Global Tech Corp', 'TX-99821');
INSERT INTO company_departments (dept_id, org_id, dept_name, budget_allocation) VALUES (1, 1, 'Engineering', 500000.00);
INSERT INTO user_profiles (user_id, username, full_name, dept_id) VALUES (1, 'jdoe', 'John Doe', 1);
INSERT INTO projects (project_id, dept_id, project_name) VALUES (101, 1, 'Migration Project Alpha');

INSERT INTO resource_usage (resource_name, usage_count) VALUES ('Database Connector', 1);
INSERT INTO logs (event_type, severity_level, log_message) VALUES ('INIT', 'INFO', 'Database schema initialized successfully');

ALTER TABLE projects ADD COLUMN extended_metadata TEXT;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE logs ADD COLUMN session_id VARCHAR(100);

ALTER TABLE organizations ADD COLUMN ceo_name VARCHAR(255);
ALTER TABLE organizations ADD COLUMN fiscal_year_start VARCHAR(10);
ALTER TABLE organizations ADD COLUMN headquarters_city VARCHAR(100);

ALTER TABLE project_tasks ADD COLUMN estimated_hours_required NUMERIC(10,2);
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);

ALTER TABLE project_assignments ADD COLUMN is_active_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN comment_note TEXT;

ALTER TABLE audit_trails ADD COLUMN module_affected VARCHAR(100);
ALTER TABLE audit_trails ADD COLUMN outcome_status VARCHAR(50);

ALTER TABLE resource_usage ADD COLUMN server_id VARCHAR(50);
ALTER TABLE resource_usage ADD COLUMN utilization_percentage NUMERIC(5,2);

ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN timezone_offset VARCHAR(10);

ALTER TABLE company_departments ADD COLUMN reporting_line_manager VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;

ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);

ALTER TABLE logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE logs ADD COLUMN stack_trace TEXT;

ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN assignment_priority VARCHAR(20);