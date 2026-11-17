DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS configuration_settings;
DROP TABLE IF EXISTS access_logs;
DROP TABLE IF EXISTS maintenance_schedules;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS report_reader;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    join_date DATE,
    salary_grade INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE,
    title VARCHAR(500),
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employee_profiles(emp_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_profiles(emp_id),
    role_type VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INTEGER,
    estimated_hours NUMERIC(10, 2),
    is_completed BOOLEAN DEFAULT FALSE,
    due_date TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    affected_table VARCHAR(100),
    record_id INTEGER,
    performed_by VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE configuration_settings (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(1000),
    updated_at TIMESTAMP
);

CREATE TABLE access_logs (
    access_id SERIAL PRIMARY KEY,
    user_name VARCHAR(100),
    ip_address VARCHAR(45),
    action VARCHAR(255),
    success BOOLEAN,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE maintenance_schedules (
    schedule_id SERIAL PRIMARY KEY,
    resource_name VARCHAR(255),
    last_maintenance DATE,
    next_maintenance DATE,
    technician_id INTEGER
);

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE report_reader WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;
GRANT SELECT, INSERT ON audit_logs TO app_user;
GRANT SELECT ON configuration_settings TO app_user;
GRANT SELECT, INSERT ON access_logs TO app_user;

GRANT SELECT ON departments TO report_reader;
GRANT SELECT ON employee_profiles TO report_reader;
GRANT SELECT ON projects TO report_reader;
GRANT SELECT ON project_members TO report_reader;
GRANT SELECT ON project_tasks TO report_reader;
GRANT SELECT ON audit_logs TO report_reader;

ALTER TABLE departments ADD COLUMN IF NOT EXISTS location VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN IF NOT EXISTS phone_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS session_id VARCHAR(100);
ALTER TABLE configuration_settings ADD COLUMN IF NOT EXISTS is_encrypted BOOLEAN;
ALTER TABLE access_logs ADD COLUMN IF NOT EXISTS browser_agent TEXT;
ALTER TABLE maintenance_schedules ADD COLUMN IF NOT EXISTS urgency_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS cost_center VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS created_by_user VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS execution_time_ms INTEGER;
ALTER TABLE configuration_settings ADD COLUMN IF NOT EXISTS category VARCHAR(50);
ALTER TABLE access_logs ADD COLUMN IF NOT EXISTS device_type VARCHAR(50);
ALTER TABLE maintenance_schedules ADD COLUMN IF NOT EXISTS location_zone VARCHAR(100);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS region_code VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN IF NOT EXISTS skill_set TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS budget_cap NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tag_labels TEXT;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS request_path TEXT;
ALTER TABLE configuration_settings ADD COLUMN IF NOT EXISTS default_value VARCHAR(1000);
ALTER TABLE access_logs ADD COLUMN IF NOT EXISTS geo_location VARCHAR(255);
ALTER TABLE maintenance_schedules ADD COLUMN IF NOT EXISTS vendor_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS head_of_dept_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN IF NOT EXISTS performance_rating NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS client_version VARCHAR(50);
ALTER TABLE configuration_settings ADD COLUMN IF NOT EXISTS environment VARCHAR(50);
ALTER TABLE access_logs ADD COLUMN IF NOT EXISTS response_code INTEGER;
ALTER TABLE maintenance_schedules ADD COLUMN IF NOT EXISTS recurrence_interval INTERVAL;