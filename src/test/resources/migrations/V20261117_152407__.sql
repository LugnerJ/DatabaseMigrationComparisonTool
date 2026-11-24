DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_audit_logs;
DROP TABLE IF EXISTS configuration_settings;
DROP TABLE IF EXISTS access_control_list;
DROP TABLE IF EXISTS maintenance_schedules;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reader;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(id),
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary_grade INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    staff_id INTEGER REFERENCES department_staff(staff_id),
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES department_staff(staff_id),
    deadline TIMESTAMP WITH TIME ZONE,
    priority INTEGER DEFAULT 3
);

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    bio TEXT,
    last_login TIMESTAMP WITH TIME ZONE,
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    event_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    actor VARCHAR(100),
    description TEXT
);

CREATE TABLE configuration_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value TEXT,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE access_control_list (
    acl_id SERIAL PRIMARY KEY,
    resource_name VARCHAR(255),
    read_access BOOLEAN DEFAULT TRUE,
    write_access BOOLEAN DEFAULT FALSE,
    owner_user VARCHAR(100)
);

CREATE TABLE maintenance_schedules (
    schedule_id SERIAL PRIMARY KEY,
    description TEXT,
    scheduled_time TIMESTAMP WITH TIME ZONE,
    is_recurring BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG-01');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR-01');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT-01');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN-01');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS-01');

INSERT INTO configuration_settings (setting_key, setting_value) VALUES ('max_connections', '100');
INSERT INTO configuration_settings (setting_key, setting_value) VALUES ('timeout_seconds', '30');
INSERT INTO configuration_settings (setting_key, setting_value) VALUES ('enable_logging', 'true');
INSERT INTO configuration_settings (setting_key, setting_value) VALUES ('theme', 'dark');
INSERT INTO configuration_settings (setting_key, setting_value) VALUES ('version', '1.0.0');

ALTER TABLE department_staff ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN email_address VARCHAR(255);
ALTER TABLE maintenance_schedules ADD COLUMN service_provider VARCHAR(255);

INSERT INTO system_audit_logs (event_type, actor, description) VALUES ('SYSTEM_INIT', 'admin', 'Initialize system tables');
INSERT INTO system_audit_logs (event_type, actor, description) VALUES ('GRANT_PERMISSIONS', 'admin', 'Grant roles to users');
INSERT INTO system_audit_logs (event_type, actor, description) VALUES ('CONFIG_UPDATE', 'admin', 'Set initial system config');
INSERT INTO system_audit_logs (event_type, actor, description) VALUES ('TABLE_MOD', 'admin', 'Added new columns to existing tables');
INSERT INTO system_audit_logs (event_type, actor, description) VALUES ('DATA_SEED', 'admin', 'Inserted seed data');

INSERT INTO access_control_list (resource_name, read_access, write_access, owner_user) VALUES ('db_root', TRUE, TRUE, 'admin');
INSERT INTO access_control_list (resource_name, read_access, write_access, owner_user) VALUES ('public_api', TRUE, FALSE, 'guest');
INSERT INTO access_control_list (resource_name, read_access, write_access, owner_user) VALUES ('audit_logs', TRUE, FALSE, 'auditor');
INSERT INTO access_control_list (resource_name, read_access, write_access, owner_user) VALUES ('staff_records', TRUE, FALSE, 'hr_mgr');
INSERT INTO access_control_list (resource_name, read_access, write_access, owner_user) VALUES ('finance_reports', TRUE, FALSE, 'fin_mgr');

INSERT INTO maintenance_schedules (description, scheduled_time, is_recurring) VALUES ('DB Backup', '2024-01-01 00:00:00+00', TRUE);
INSERT INTO maintenance_schedules (description, scheduled_time, is_recurring) VALUES ('Index Optimization', '2024-01-02 01:00:00+00', TRUE);
INSERT INTO maintenance_schedules (description, scheduled_time, is_recurring) VALUES ('Cache Clear', '2024-01-03 02:00:00+00', TRUE);
INSERT INTO maintenance_schedules (description, scheduled_time, is_recurring) VALUES ('Log Rotation', '2024-01-04 03:00:00+00', TRUE);
INSERT INTO maintenance_schedules (description, scheduled_time, is_recurring) VALUES ('Security Audit', '2024-01-05 04:00:00+00', FALSE);

INSERT INTO projects (project_name, start_date, budget) VALUES ('Migration Alpha', '2024-02-01', 50000.00);
INSERT INTO projects (project_name, start_date, budget) VALUES ('Migration Beta', '2024-03-01', 75000.00);
INSERT INTO projects (project_name, start_date, budget) VALUES ('Migration Gamma', '2024-04-01', 25000.00);
INSERT INTO projects (project_name, start_date, budget) VALUES ('Migration Delta', '2024-05-01', 100000.00);
INSERT INTO projects (project_name, start_date, budget) VALUES ('Migration Epsilon', '2024-06-01', 150000.00);

UPDATE users_profiles SET is_admin = TRUE WHERE username = 'admin';
UPDATE departments SET is_active = FALSE WHERE name = 'Marketing';
UPDATE projects SET status = 'active' WHERE budget > 50000;
UPDATE configuration_settings SET setting_value = '1000' WHERE setting_key = 'max_connections';
UPDATE access_control_list SET read_access = FALSE WHERE resource_name = 'public_api';