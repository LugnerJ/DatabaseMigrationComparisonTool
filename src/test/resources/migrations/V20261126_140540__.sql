DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_branches;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_settings;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS data_analyst;

CREATE TABLE company_branches (
    branch_id SERIAL PRIMARY KEY,
    branch_code VARCHAR(10) UNIQUE NOT NULL,
    location_name TEXT NOT NULL,
    floor_count INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    branch_id INTEGER REFERENCES company_branches(branch_id),
    dept_name VARCHAR(100) NOT NULL,
    manager_email VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    headcount_target INTEGER
);

CREATE TABLE employee_profiles (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    full_name TEXT NOT NULL,
    job_title VARCHAR(100),
    hired_date DATE,
    salary_grade INTEGER,
    remote_eligible BOOLEAN DEFAULT FALSE,
    emergency_contact TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    deadline_date DATE,
    priority_level INTEGER,
    lead_emp_id INTEGER REFERENCES employee_profiles(emp_id),
    status_tag VARCHAR(50)
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_profiles(emp_id),
    role_description TEXT,
    allocated_hours_weekly INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_duration_days INTEGER,
    priority_order INTEGER
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type TEXT,
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    user_identity TEXT,
    details_payload TEXT
);

CREATE TABLE system_settings (
    setting_key VARCHAR(50) PRIMARY KEY,
    setting_value TEXT,
    last_updated_by TEXT,
    environment_mode VARCHAR(20)
);

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO company_branches (branch_code, location_name) VALUES ('HQ-01', 'New York City');
INSERT INTO company_branches (branch_code, location_name) VALUES ('BR-02', 'London');
INSERT INTO company_branches (branch_code, location_name) VALUES ('BR-03', 'Tokyo');
INSERT INTO company_branches (branch_code, location_name) VALUES ('BR-04', 'Berlin');
INSERT INTO company_branches (branch_code, location_name) VALUES ('BR-05', 'Sydney');

INSERT INTO departments (branch_id, dept_name, budget_allocation) VALUES (1, 'Engineering', 500000.00);
INSERT INTO departments (branch_id, dept_name, budget_allocation) VALUES (1, 'Marketing', 250000.00);
INSERT INTO departments (branch_id, dept_name, budget_allocation) VALUES (2, 'Sales', 300000.00);

INSERT INTO employee_profiles (full_name, job_title) VALUES ('Alice Johnson', 'Senior Engineer');
INSERT INTO employee_profiles (full_name, job_title) VALUES ('Bob Smith', 'Marketing Lead');
INSERT INTO employee_profiles (full_name, job_title) VALUES ('Charlie Davis', 'Sales Representative');

INSERT INTO projects (project_name, priority_level) VALUES ('Cloud Migration', 1);
INSERT INTO projects (project_name, priority_level) VALUES ('Market Expansion', 2);

INSERT INTO system_settings (setting_key, setting_value, environment_mode) VALUES ('max_connections', '100', 'prod');
INSERT INTO system_settings (setting_key, setting_value, environment_mode) VALUES ('timeout_ms', '5000', 'prod');

ALTER TABLE projects ADD COLUMN version_code INTEGER DEFAULT 1;
ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10) DEFAULT 'DEPT-00';
ALTER TABLE company_branches ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN assignee_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER DEFAULT 1;
ALTER TABLE system_settings ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE company_branches ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE employee_profiles ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_source VARCHAR(50);
ALTER TABLE system_settings ADD COLUMN category_group VARCHAR(50);
ALTER TABLE company_branches ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employee_profiles ADD COLUMN primary_skill VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN created_by VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(50);
ALTER TABLE system_settings ADD COLUMN description_text TEXT;
ALTER TABLE company_branches ADD COLUMN country_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN language_pref VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_lead_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN task_tag VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(10);
ALTER TABLE system_settings ADD COLUMN auth_required BOOLEAN DEFAULT TRUE;
ALTER TABLE company_branches ADD COLUMN latitude NUMERIC(10,8);
ALTER TABLE departments ADD COLUMN is_remote_capable BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_profiles ADD COLUMN social_handle VARCHAR(50);
ALTER TABLE projects ADD COLUMN start_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_tasks ADD COLUMN completion_date DATE;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE system_settings ADD COLUMN min_version_req VARCHAR(10);
ALTER TABLE company_branches ADD COLUMN longitude NUMERIC(11,8);
ALTER TABLE departments ADD COLUMN office_type VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN security_clearance INTEGER;
ALTER TABLE projects ADD COLUMN internal_reference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN browser_info TEXT;
ALTER TABLE system_settings ADD COLUMN update_frequency_days INTEGER;
ALTER TABLE company_branches ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN probation_end DATE;
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN hours_logged INTEGER;
ALTER TABLE audit_logs ADD COLUMN action_taken TEXT;
ALTER TABLE system_settings ADD COLUMN contact_support_email VARCHAR(255);