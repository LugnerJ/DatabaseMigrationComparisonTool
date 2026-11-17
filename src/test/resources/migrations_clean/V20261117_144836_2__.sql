DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS system_audit_logs;
DROP TABLE IF EXISTS application_settings;
DROP USER IF EXISTS service_account_read;
DROP USER IF EXISTS service_account_write;
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name TEXT NOT NULL,
    internal_code VARCHAR(10) UNIQUE,
    head_of_department TEXT,
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_profiles (
    employee_id SERIAL PRIMARY KEY,
    full_name TEXT NOT NULL,
    email_address TEXT UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER REFERENCES company_departments(department_id),
    job_title TEXT,
    salary_grade INTEGER,
    active_status BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    manager_id INTEGER REFERENCES employee_profiles(employee_id),
    start_date DATE,
    end_date DATE,
    status_label TEXT,
    priority_level INTEGER
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name TEXT,
    deadline_date DATE,
    completion_percentage INTEGER DEFAULT 0
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    assigned_to INTEGER REFERENCES employee_profiles(employee_id),
    task_description TEXT,
    task_complexity INTEGER,
    estimated_hours NUMERIC(10, 2)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_name TEXT,
    comment_text TEXT,
    submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_profiles(employee_id),
    role_type TEXT,
    allocated_percentage INTEGER
);
CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    event_action TEXT,
    source_user TEXT,
    target_object TEXT,
    severity_rank INTEGER
);
CREATE TABLE application_settings (
    setting_key TEXT PRIMARY KEY,
    setting_value TEXT,
    environment_name TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER service_account_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_account_write WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO service_account_read;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_account_write;
INSERT INTO company_departments (department_name, internal_code, budget_allocation) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO company_departments (department_name, internal_code, budget_allocation) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO employee_profiles (full_name, email_address, department_id, job_title) VALUES ('Alice Smith', 'alice@company.com', 1, 'Lead Developer');
INSERT INTO employee_profiles (full_name, email_address, department_id, job_title) VALUES ('Bob Jones', 'bob@company.com', 2, 'Marketing Manager');
INSERT INTO projects (project_name, manager_id, status_label, priority_level) VALUES ('System Migration', 1, 'In Progress', 1);
INSERT INTO project_milestones (project_id, milestone_name, deadline_date) VALUES (1, 'Phase 1', '2024-12-31');
INSERT INTO project_tasks (milestone_id, task_description, estimated_hours) VALUES (1, 'Initial Database Schema Design', 40.00);
INSERT INTO application_settings (setting_key, setting_value, environment_name) VALUES ('version', '1.0.0', 'production');
INSERT INTO system_audit_logs (event_action, source_user, target_object, severity_rank) VALUES ('INIT', 'admin', 'system', 1);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact TEXT;
ALTER TABLE employee_profiles ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN linkedin_profile TEXT;
ALTER TABLE employee_profiles ADD COLUMN language_preference TEXT;
ALTER TABLE employee_profiles ADD COLUMN office_location TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN cloud_provider TEXT;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_url TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN visibility_level TEXT;
ALTER TABLE system_audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE system_audit_logs ADD COLUMN browser_info TEXT;
ALTER TABLE system_audit_logs ADD COLUMN session_id TEXT;
ALTER TABLE system_audit_logs ADD COLUMN request_method TEXT;
ALTER TABLE system_audit_logs ADD COLUMN response_status INTEGER;
ALTER TABLE application_settings ADD COLUMN description TEXT;
ALTER TABLE application_settings ADD COLUMN is_mutable BOOLEAN DEFAULT TRUE;
ALTER TABLE application_settings ADD COLUMN owner_group TEXT;
ALTER TABLE application_settings ADD COLUMN category_type TEXT;
ALTER TABLE application_settings ADD COLUMN validation_regex TEXT;
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE company_departments ADD COLUMN country_code VARCHAR(3);
ALTER TABLE company_departments ADD COLUMN manager_extension INTEGER;
ALTER TABLE company_departments ADD COLUMN cost_center_id TEXT;
CREATE INDEX idx_emp_email ON employee_profiles(email_address);
CREATE INDEX idx_task_milestone ON project_tasks(milestone_id);
CREATE INDEX idx_audit_timestamp ON system_audit_logs(event_timestamp);
CREATE INDEX idx_proj_status ON projects(status_label);
CREATE INDEX idx_dept_code ON company_departments(internal_code);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_milestone_proj ON project_milestones(project_id);
CREATE INDEX idx_assignment_emp ON project_assignments(employee_id);
CREATE INDEX idx_settings_key ON application_settings(setting_key);
CREATE INDEX idx_proj_priority ON projects(priority_level);
VACUUM ANALYZE;