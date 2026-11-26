DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS application_users;
DROP TABLE IF EXISTS system_audit_logs;
DROP USER IF EXISTS service_account_admin;
DROP USER IF EXISTS service_account_read;

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    company_name TEXT NOT NULL,
    tax_identifier TEXT UNIQUE,
    founded_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    department_name TEXT NOT NULL,
    budget_allocation NUMERIC(15, 2),
    manager_email TEXT
);

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    full_name TEXT,
    email_address TEXT UNIQUE,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    project_code TEXT UNIQUE NOT NULL,
    project_description TEXT,
    start_date DATE,
    end_date DATE,
    status_flag TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES application_users(user_id),
    role_description TEXT
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_label TEXT,
    completion_percentage INTEGER,
    deadline_date TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    priority_rank INTEGER,
    assigned_to_user_id INTEGER REFERENCES application_users(user_id),
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_body TEXT,
    written_by_user_id INTEGER REFERENCES application_users(user_id),
    comment_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    resource_id INTEGER,
    allocation_status TEXT
);

CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    event_code TEXT,
    affected_table TEXT,
    executor_user TEXT
);

CREATE USER service_account_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_account_read WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE companies TO service_account_admin;
GRANT ALL PRIVILEGES ON TABLE company_departments TO service_account_admin;
GRANT ALL PRIVILEGES ON TABLE application_users TO service_account_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO service_account_admin;
GRANT ALL PRIVILEGES ON TABLE project_members TO service_account_admin;
GRANT ALL PRIVILEGES ON TABLE project_milestones TO service_account_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO service_account_admin;
GRANT ALL PRIVILEGES ON TABLE task_comments TO service_account_admin;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO service_account_admin;
GRANT ALL PRIVILEGES ON TABLE system_audit_logs TO service_account_admin;

GRANT SELECT ON TABLE companies TO service_account_read;
GRANT SELECT ON TABLE company_departments TO service_account_read;
GRANT SELECT ON TABLE projects TO service_account_read;
GRANT SELECT ON TABLE project_members TO service_account_read;
GRANT SELECT ON TABLE project_milestones TO service_account_read;
GRANT SELECT ON TABLE project_tasks TO service_account_read;
GRANT SELECT ON TABLE task_comments TO service_account_read;

ALTER TABLE companies ADD COLUMN internal_notes TEXT;
ALTER TABLE application_users ADD COLUMN failed_login_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN region_code TEXT;
ALTER TABLE companies ADD COLUMN registration_number TEXT;
ALTER TABLE project_milestones ADD COLUMN complexity_score INTEGER;
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_required TEXT;
ALTER TABLE system_audit_logs ADD COLUMN request_origin TEXT;
ALTER TABLE application_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;

INSERT INTO companies (company_name, tax_identifier) VALUES ('Acme Corp', 'TX1001');
INSERT INTO application_users (username, password_hash) VALUES ('admin_user', 'iAmAHighlySecure!Password!1');
INSERT INTO projects (project_code, status_flag) VALUES ('P-ALPHA', 'OPEN');
INSERT INTO company_departments (department_name, manager_email) VALUES ('Engineering', 'eng@acme.com');
INSERT INTO project_tasks (task_name, estimated_hours) VALUES ('Initial Setup', 40);
INSERT INTO system_audit_logs (event_code, affected_table) VALUES ('INIT', 'schema_init');
INSERT INTO project_members (role_description) VALUES ('Lead Architect');
INSERT INTO project_milestones (milestone_label) VALUES ('Phase 1');
INSERT INTO task_comments (comment_body) VALUES ('Started work');
INSERT INTO project_assignments (allocation_status) VALUES ('PENDING');