DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS data_analyst;

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(50) NOT NULL,
    log_message TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    bio TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(150) NOT NULL,
    location VARCHAR(200),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_name VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES user_profiles(user_id)
);

INSERT INTO company_departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO company_departments (dept_name, location, budget) VALUES ('Sales', 'Building B', 250000.00);

INSERT INTO user_profiles (username, email, bio) VALUES ('alice_dev', 'alice@company.com', 'Lead Developer');
INSERT INTO user_profiles (username, email, bio) VALUES ('bob_sales', 'bob@company.com', 'Account Manager');

INSERT INTO projects (dept_id, project_name, start_date, end_date, status) VALUES (1, 'Cloud Migration', '2024-01-01', '2024-12-31', 'In Progress');
INSERT INTO projects (dept_id, project_name, start_date, end_date, status) VALUES (2, 'Market Analysis', '2024-02-01', '2024-06-01', 'Planned');

INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Architect');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 2, 'Coordinator');

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Setup Cluster', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Load Data', 2, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'Review Trends', 3, 2);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN security_level INTEGER;
ALTER TABLE user_profiles ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN office_address TEXT;
ALTER TABLE user_profiles ADD COLUMN remote_access BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN salary_bracket INTEGER;
ALTER TABLE user_profiles ADD COLUMN hiring_date DATE;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(50);
ALTER TABLE projects ADD COLUMN server_cluster_id INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_window_start TIMESTAMP;
ALTER TABLE projects ADD COLUMN maintenance_window_end TIMESTAMP;
ALTER TABLE projects ADD COLUMN disaster_recovery_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN audit_required BOOLEAN;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_blocker BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_gate_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN review_comments TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN automated_test_run BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN source_ip VARCHAR(45);
ALTER TABLE system_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN application_version VARCHAR(20);
ALTER TABLE system_logs ADD COLUMN module_name VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN thread_id INTEGER;
ALTER TABLE system_logs ADD COLUMN cpu_usage_pct NUMERIC(5, 2);
ALTER TABLE system_logs ADD COLUMN memory_usage_mb NUMERIC(10, 2);
ALTER TABLE system_logs ADD COLUMN disk_io_ops INTEGER;
ALTER TABLE system_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN manager_id INTEGER;
ALTER TABLE company_departments ADD COLUMN hr_contact_email VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE company_departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE company_departments ADD COLUMN fiscal_year_end INTEGER;
ALTER TABLE company_departments ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN headquarters_address TEXT;
ALTER TABLE company_departments ADD COLUMN is_subsidiary BOOLEAN;
ALTER TABLE company_departments ADD COLUMN parent_dept_id INTEGER;