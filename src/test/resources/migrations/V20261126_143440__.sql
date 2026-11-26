DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS dev_user_01;
DROP USER IF EXISTS analyst_user_01;
CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'active',
    last_login TIMESTAMP,
    login_count INT DEFAULT 0
);
CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(200) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    manager_id INT,
    budget NUMERIC(15, 2),
    location_city VARCHAR(100),
    office_floor INT,
    is_operational BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(250) NOT NULL,
    dept_id INT REFERENCES company_departments(dept_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INT,
    total_estimated_hours INT,
    description TEXT,
    is_public BOOLEAN DEFAULT FALSE,
    owner_id INT REFERENCES user_profiles(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES user_profiles(user_id),
    role_title VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE,
    access_level INT DEFAULT 1,
    is_lead BOOLEAN DEFAULT FALSE,
    comments TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(300) NOT NULL,
    assigned_user_id INT REFERENCES user_profiles(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    difficulty_score INT,
    tags VARCHAR(255),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    severity_level INT,
    log_message TEXT,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(100),
    affected_row_id INT,
    user_initiated_id INT
);
CREATE USER dev_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO dev_user_01;
ALTER TABLE user_profiles ADD COLUMN internal_rank INT DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN department_id INT;
ALTER TABLE user_profiles ADD COLUMN region_code VARCHAR(5);
ALTER TABLE user_profiles ADD COLUMN preferred_theme VARCHAR(20) DEFAULT 'dark';
ALTER TABLE user_profiles ADD COLUMN notification_preference VARCHAR(20) DEFAULT 'email';
ALTER TABLE company_departments ADD COLUMN region_id INT;
ALTER TABLE company_departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE company_departments ADD COLUMN external_partner_id INT;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN blocker_id INT;
ALTER TABLE project_tasks ADD COLUMN recurrence_pattern VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN category_id INT;
ALTER TABLE project_tasks ADD COLUMN audit_trail_id INT;
ALTER TABLE system_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE system_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE system_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN user_agent TEXT;
ALTER TABLE system_logs ADD COLUMN application_version VARCHAR(20);
ALTER TABLE system_logs ADD COLUMN error_code INT;
ALTER TABLE system_logs ADD COLUMN latency_ms INT;
ALTER TABLE system_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN environment VARCHAR(20);
INSERT INTO company_departments (dept_name, dept_code) VALUES ('Engineering', 'ENG');
INSERT INTO company_departments (dept_name, dept_code) VALUES ('Human Resources', 'HR');
INSERT INTO company_departments (dept_name, dept_code) VALUES ('Finance', 'FIN');
INSERT INTO company_departments (dept_name, dept_code) VALUES ('Sales', 'SAL');
INSERT INTO company_departments (dept_name, dept_code) VALUES ('Marketing', 'MKT');
INSERT INTO company_departments (dept_name, dept_code) VALUES ('Legal', 'LGL');
INSERT INTO company_departments (dept_name, dept_code) VALUES ('Operations', 'OPS');
INSERT INTO company_departments (dept_name, dept_code) VALUES ('Research', 'RES');
INSERT INTO company_departments (dept_name, dept_code) VALUES ('Support', 'SUP');
INSERT INTO company_departments (dept_name, dept_code) VALUES ('Product', 'PROD');