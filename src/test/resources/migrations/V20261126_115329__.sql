DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS audit_records;
DROP TABLE IF EXISTS category_metadata;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP USER IF EXISTS service_app;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    internal_code VARCHAR(10) UNIQUE,
    head_of_department VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    full_name VARCHAR(100),
    email_address VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    employee_status VARCHAR(20),
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP,
    preferences_data TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_estimate NUMERIC(15, 2),
    lead_manager_id INTEGER REFERENCES user_profiles(user_id),
    priority_level INTEGER DEFAULT 0,
    status_code VARCHAR(20),
    project_tags TEXT[]
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_description VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    complexity_score INTEGER,
    feedback_notes TEXT
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    message_text TEXT,
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    source_module VARCHAR(100),
    user_initiator VARCHAR(50)
);

CREATE TABLE audit_records (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation_type VARCHAR(10),
    record_id INTEGER,
    changed_by VARCHAR(50),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    previous_value TEXT,
    new_value TEXT
);

CREATE TABLE category_metadata (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100),
    parent_id INTEGER REFERENCES category_metadata(category_id),
    description TEXT,
    sort_order INTEGER,
    is_public BOOLEAN DEFAULT TRUE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON audit_records TO manager_role;

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT ON system_logs TO analyst_role;

GRANT manager_role TO service_app;

ALTER TABLE departments ADD COLUMN internal_note TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE category_metadata ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

INSERT INTO departments (department_name, internal_code, budget_allocation) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (department_name, internal_code, budget_allocation) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO departments (department_name, internal_code, budget_allocation) VALUES ('Sales', 'SAL', 250000.00);

INSERT INTO category_metadata (category_name, sort_order) VALUES ('Software Development', 1);
INSERT INTO category_metadata (category_name, sort_order) VALUES ('Infrastructure', 2);
INSERT INTO category_metadata (category_name, sort_order) VALUES ('Cloud Services', 3);

INSERT INTO user_profiles (username, email_address, employee_status) VALUES ('admin_user', 'admin@company.com', 'Active');
INSERT INTO user_profiles (username, email_address, employee_status) VALUES ('dev_one', 'dev1@company.com', 'Active');

INSERT INTO projects (title, status_code) VALUES ('Migration Project', 'IN_PROGRESS');
INSERT INTO projects (title, status_code) VALUES ('Security Audit', 'PLANNED');

INSERT INTO system_logs (log_level, message_text, source_module) VALUES ('INFO', 'System initialization completed', 'CORE');
INSERT INTO system_logs (log_level, message_text, source_module) VALUES ('WARN', 'Database migration applied', 'MIGRATOR');

INSERT INTO audit_records (table_name, operation_type, record_id, changed_by) VALUES ('projects', 'INSERT', 1, 'system');
INSERT INTO audit_records (table_name, operation_type, record_id, changed_by) VALUES ('projects', 'INSERT', 2, 'system');

INSERT INTO project_tasks (task_name, is_completed) VALUES ('Configure Database', FALSE);
INSERT INTO project_tasks (task_name, is_completed) VALUES ('Setup Users', FALSE);

COMMIT;