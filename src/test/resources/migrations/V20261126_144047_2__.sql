DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS system_audit_logs;
DROP TABLE IF EXISTS task_categories;
DROP TABLE IF EXISTS priority_levels;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(200),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    account_created TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_categories (
    category_id INTEGER PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL
);

CREATE TABLE priority_levels (
    priority_id INTEGER PRIMARY KEY,
    level_name VARCHAR(50) NOT NULL,
    urgency_score INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    category_id INTEGER REFERENCES task_categories(category_id),
    priority_id INTEGER REFERENCES priority_levels(priority_id),
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(100),
    performed_by VARCHAR(50),
    execution_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(100),
    row_id INTEGER
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_profiles TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE system_audit_logs TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_categories TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE priority_levels TO app_admin;

GRANT SELECT ON TABLE departments TO data_analyst;
GRANT SELECT ON TABLE users TO data_analyst;
GRANT SELECT ON TABLE employee_profiles TO data_analyst;
GRANT SELECT ON TABLE projects TO data_analyst;
GRANT SELECT ON TABLE project_tasks TO data_analyst;
GRANT SELECT ON TABLE project_assignments TO data_analyst;
GRANT SELECT ON TABLE system_audit_logs TO data_analyst;

INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (2, 'Human Resources', 'Building B', 150000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (3, 'Marketing', 'Building C', 250000.00);

INSERT INTO task_categories (category_id, category_name) VALUES (1, 'Backend Development');
INSERT INTO task_categories (category_id, category_name) VALUES (2, 'Frontend Development');
INSERT INTO task_categories (category_id, category_name) VALUES (3, 'Infrastructure');

INSERT INTO priority_levels (priority_id, level_name, urgency_score) VALUES (1, 'Critical', 10);
INSERT INTO priority_levels (priority_id, level_name, urgency_score) VALUES (2, 'High', 8);
INSERT INTO priority_levels (priority_id, level_name, urgency_score) VALUES (3, 'Medium', 5);
INSERT INTO priority_levels (priority_id, level_name, urgency_score) VALUES (4, 'Low', 2);

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN access_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_threshold INTEGER;
ALTER TABLE employee_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE system_audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE system_audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE task_categories ADD COLUMN color_code VARCHAR(10);
ALTER TABLE task_categories ADD COLUMN display_order INTEGER;
ALTER TABLE priority_levels ADD COLUMN sla_hours INTEGER;
ALTER TABLE priority_levels ADD COLUMN color_hex VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN remote_work_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE system_audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE system_audit_logs ADD COLUMN user_agent VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_role_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN security_clearance VARCHAR(50);