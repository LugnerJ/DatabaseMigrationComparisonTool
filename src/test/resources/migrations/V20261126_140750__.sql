DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS project_files;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_title TEXT
);

CREATE TABLE project_files (
    file_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    file_name TEXT,
    file_path TEXT,
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_metadata (
    metadata_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    category TEXT,
    priority_rank INTEGER,
    tags TEXT[]
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT,
    status TEXT,
    due_date TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users (username, email, access_level) VALUES ('admin_user', 'admin@corp.com', 10);
INSERT INTO users (username, email, access_level) VALUES ('dev_user', 'dev@corp.com', 5);

INSERT INTO projects (project_name, budget) VALUES ('Alpha Project', 10000.00);
INSERT INTO projects (project_name, budget) VALUES ('Beta Project', 25000.00);

GRANT SELECT, INSERT, UPDATE ON users TO application_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_files TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_metadata TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_manager;

GRANT SELECT ON users TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN department_code TEXT;
ALTER TABLE users ADD COLUMN office_location TEXT;
ALTER TABLE users ADD COLUMN profile_summary TEXT;
ALTER TABLE users ADD COLUMN employment_type TEXT;
ALTER TABLE users ADD COLUMN emergency_contact TEXT;
ALTER TABLE users ADD COLUMN security_clearance TEXT;

ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN contract_type TEXT;
ALTER TABLE projects ADD COLUMN region_code TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN accounting_code TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;

ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_updated_by TEXT;
ALTER TABLE project_tasks ADD COLUMN reference_link TEXT;

ALTER TABLE project_files ADD COLUMN file_size_kb INTEGER;
ALTER TABLE project_files ADD COLUMN mime_type TEXT;
ALTER TABLE project_files ADD COLUMN storage_bucket TEXT;
ALTER TABLE project_files ADD COLUMN encryption_key_id TEXT;
ALTER TABLE project_files ADD COLUMN checksum_value TEXT;
ALTER TABLE project_files ADD COLUMN original_author TEXT;
ALTER TABLE project_files ADD COLUMN revision_number INTEGER;
ALTER TABLE project_files ADD COLUMN retention_policy_years INTEGER;

ALTER TABLE project_metadata ADD COLUMN internal_audit_ref TEXT;
ALTER TABLE project_metadata ADD COLUMN compliance_standard TEXT;
ALTER TABLE project_metadata ADD COLUMN funding_source TEXT;
ALTER TABLE project_metadata ADD COLUMN language_locale TEXT;
ALTER TABLE project_metadata ADD COLUMN version_major INTEGER;
ALTER TABLE project_metadata ADD COLUMN version_minor INTEGER;
ALTER TABLE project_metadata ADD COLUMN documentation_url TEXT;
ALTER TABLE project_metadata ADD COLUMN deprecation_date DATE;

ALTER TABLE project_members ADD COLUMN joined_date DATE;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN shift_pattern TEXT;
ALTER TABLE project_members ADD COLUMN location_site TEXT;
ALTER TABLE project_members ADD COLUMN clearance_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_members ADD COLUMN skill_set_tags TEXT[];

ALTER TABLE project_assignments ADD COLUMN workload_factor NUMERIC(3,2);
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_timestamp TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN resource_type TEXT;
ALTER TABLE project_assignments ADD COLUMN cost_center TEXT;
ALTER TABLE project_assignments ADD COLUMN billable_status BOOLEAN DEFAULT TRUE;