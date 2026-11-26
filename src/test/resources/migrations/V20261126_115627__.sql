DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS companies;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    tax_id TEXT UNIQUE NOT NULL,
    founded_date DATE DEFAULT CURRENT_DATE,
    headquarters_address TEXT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    dept_name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    job_title TEXT,
    active_status BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    proj_name TEXT NOT NULL,
    start_date DATE,
    deadline DATE,
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employee_profiles(emp_id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_name TEXT NOT NULL,
    description TEXT,
    status TEXT,
    assigned_to INTEGER REFERENCES employee_profiles(emp_id),
    due_date TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO companies (name, tax_id, headquarters_address) VALUES ('TechCorp', 'TX12345', '123 Silicon Valley');
INSERT INTO departments (company_id, dept_name, budget) VALUES (1, 'Engineering', 500000.00);
INSERT INTO departments (company_id, dept_name, budget) VALUES (1, 'Human Resources', 150000.00);
INSERT INTO employee_profiles (dept_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@techcorp.com', 85000);
INSERT INTO employee_profiles (dept_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@techcorp.com', 92000);
INSERT INTO projects (company_id, proj_name, priority_level) VALUES (1, 'Cloud Migration', 1);
INSERT INTO project_members (proj_id, emp_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_tasks (proj_id, task_name, status, assigned_to) VALUES (1, 'Server Setup', 'IN_PROGRESS', 1);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_name TEXT,
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_user TEXT
);

CREATE TABLE system_settings (
    key TEXT PRIMARY KEY,
    val TEXT
);

CREATE TABLE logs_archive (
    id SERIAL PRIMARY KEY,
    data TEXT
);

CREATE TABLE config_history (
    id SERIAL PRIMARY KEY,
    setting_key TEXT,
    old_value TEXT,
    new_value TEXT
);

CREATE TABLE internal_notes (
    id SERIAL PRIMARY KEY,
    note_content TEXT
);

CREATE TABLE backup_metadata (
    id SERIAL PRIMARY KEY,
    path TEXT
);

CREATE TABLE maintenance_schedule (
    id SERIAL PRIMARY KEY,
    start_time TIMESTAMP,
    duration_minutes INTEGER
);

CREATE TABLE error_reports (
    id SERIAL PRIMARY KEY,
    code INTEGER,
    message TEXT
);

CREATE TABLE access_requests (
    id SERIAL PRIMARY KEY,
    user_name TEXT,
    requested_at TIMESTAMP
);

CREATE TABLE server_nodes (
    id SERIAL PRIMARY KEY,
    node_name TEXT
);

CREATE TABLE network_configs (
    id SERIAL PRIMARY KEY,
    ip_address TEXT
);

CREATE TABLE resource_usage (
    id SERIAL PRIMARY KEY,
    cpu_load INTEGER
);

CREATE TABLE database_stats (
    id SERIAL PRIMARY KEY,
    table_name TEXT
);

CREATE TABLE batch_jobs (
    id SERIAL PRIMARY KEY,
    job_type TEXT
);

CREATE TABLE performance_metrics (
    id SERIAL PRIMARY KEY,
    metric_name TEXT
);

CREATE TABLE security_alerts (
    id SERIAL PRIMARY KEY,
    severity TEXT
);

CREATE TABLE user_sessions (
    id SERIAL PRIMARY KEY,
    session_token TEXT
);

CREATE TABLE api_keys (
    id SERIAL PRIMARY KEY,
    key_hash TEXT
);

CREATE TABLE version_control (
    id SERIAL PRIMARY KEY,
    version_tag TEXT
);

CREATE TABLE environment_vars (
    id SERIAL PRIMARY KEY,
    var_name TEXT
);

CREATE TABLE deployment_status (
    id SERIAL PRIMARY KEY,
    is_live BOOLEAN
);

CREATE TABLE cloud_instances (
    id SERIAL PRIMARY KEY,
    instance_id TEXT
);

CREATE TABLE storage_volumes (
    id SERIAL PRIMARY KEY,
    size_gb INTEGER
);

ALTER TABLE companies ADD COLUMN website TEXT;
ALTER TABLE departments ADD COLUMN manager_name TEXT;
ALTER TABLE employee_profiles ADD COLUMN personal_email TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority INTEGER;