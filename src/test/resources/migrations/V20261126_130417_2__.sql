DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS organization_departments;
DROP TABLE IF EXISTS system_organizations;
DROP TABLE IF EXISTS system_audit_logs;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS application_worker;
DROP USER IF EXISTS application_readonly;

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE system_organizations (
    organization_id SERIAL PRIMARY KEY,
    org_name TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    tax_id TEXT,
    headquarters_address TEXT
);

CREATE TABLE organization_departments (
    dept_id SERIAL PRIMARY KEY,
    organization_id INT REFERENCES system_organizations(organization_id),
    dept_name TEXT NOT NULL,
    manager_name TEXT,
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    dept_id INT REFERENCES organization_departments(dept_id),
    full_name TEXT,
    joined_date DATE DEFAULT CURRENT_DATE,
    last_login TIMESTAMP WITH TIME ZONE,
    is_verified BOOLEAN DEFAULT FALSE,
    preferred_language TEXT DEFAULT 'en'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    org_id INT REFERENCES system_organizations(organization_id),
    project_name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INT DEFAULT 1,
    status_label TEXT DEFAULT 'planning'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES user_profiles(user_id),
    role_title TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    milestone_title TEXT NOT NULL,
    target_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title TEXT NOT NULL,
    task_description TEXT,
    assigned_user_id INT REFERENCES user_profiles(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_urgent BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES user_profiles(user_id),
    comment_body TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_attachments (
    attachment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    file_name TEXT,
    file_path TEXT,
    uploaded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    actor_username TEXT,
    action_type TEXT,
    table_affected TEXT,
    record_id INT,
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_worker;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO application_readonly;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO application_manager;

ALTER TABLE system_organizations ADD COLUMN contact_phone TEXT;
ALTER TABLE system_organizations ADD COLUMN region_code TEXT;
ALTER TABLE user_profiles ADD COLUMN internal_rank INT;
ALTER TABLE user_profiles ADD COLUMN active_status BOOLEAN;
ALTER TABLE projects ADD COLUMN project_budget NUMERIC(18,2);
ALTER TABLE projects ADD COLUMN completion_percentage INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN complexity_index INT;
ALTER TABLE task_comments ADD COLUMN reaction_count INT;
ALTER TABLE task_attachments ADD COLUMN file_size_bytes BIGINT;
ALTER TABLE system_audit_logs ADD COLUMN request_ip_address TEXT;
ALTER TABLE system_audit_logs ADD COLUMN session_id TEXT;
ALTER TABLE organization_departments ADD COLUMN floor_number INT;
ALTER TABLE organization_departments ADD COLUMN internal_extension_number TEXT;
ALTER TABLE project_milestones ADD COLUMN completion_note TEXT;
ALTER TABLE project_milestones ADD COLUMN priority_weight INT;
ALTER TABLE project_members ADD COLUMN security_clearance_level INT;
ALTER TABLE project_members ADD COLUMN vacation_coverage_user_id INT;
ALTER TABLE task_attachments ADD COLUMN is_encrypted BOOLEAN;
ALTER TABLE task_attachments ADD COLUMN encryption_algorithm TEXT;
ALTER TABLE system_organizations ADD COLUMN registration_number TEXT;
ALTER TABLE system_organizations ADD COLUMN incorporation_year INT;
ALTER TABLE user_profiles ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE user_profiles ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE projects ADD COLUMN currency_code TEXT;
ALTER TABLE projects ADD COLUMN billing_method TEXT;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE task_comments ADD COLUMN thread_reference_id INT;
ALTER TABLE task_comments ADD COLUMN attachment_reference_id INT;
ALTER TABLE system_audit_logs ADD COLUMN error_code TEXT;
ALTER TABLE system_audit_logs ADD COLUMN latency_ms INT;
ALTER TABLE organization_departments ADD COLUMN head_office_location TEXT;
ALTER TABLE organization_departments ADD COLUMN primary_service_sector TEXT;
ALTER TABLE project_milestones ADD COLUMN owner_user_id INT;
ALTER TABLE project_milestones ADD COLUMN status_update_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN employment_type TEXT;
ALTER TABLE project_members ADD COLUMN contract_end_date DATE;
ALTER TABLE task_attachments ADD COLUMN mime_type TEXT;
ALTER TABLE task_attachments ADD COLUMN file_extension TEXT;