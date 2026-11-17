DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS audit_trails;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reporter;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    org_name TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    tax_id TEXT,
    contact_email TEXT,
    billing_address TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status TEXT
);
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    org_id INTEGER REFERENCES organizations(org_id),
    first_name TEXT,
    last_name TEXT,
    date_of_birth DATE,
    phone_number TEXT,
    department TEXT,
    job_title TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name TEXT,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    deadline TIMESTAMP,
    description TEXT
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level TEXT,
    event_message TEXT,
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    source_module TEXT
);
CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    table_name TEXT,
    operation TEXT,
    performed_by TEXT,
    change_summary TEXT,
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
ALTER TABLE organizations ADD COLUMN meta_data TEXT;
ALTER TABLE organizations ADD COLUMN primary_contact_id INTEGER;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE users_profiles ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE system_logs ADD COLUMN request_id TEXT;
ALTER TABLE audit_trails ADD COLUMN affected_row_id INTEGER;
GRANT SELECT, INSERT, UPDATE ON organizations TO app_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO app_admin;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_admin;
GRANT SELECT ON organizations TO app_reporter;
GRANT SELECT ON projects TO app_reporter;
GRANT SELECT ON users_profiles TO app_reporter;
GRANT SELECT ON project_tasks TO app_reporter;
GRANT SELECT ON system_logs TO app_reporter;
INSERT INTO organizations (org_name, tax_id, contact_email) VALUES ('Global Tech Solutions', 'TX-9988', 'contact@global.com');
INSERT INTO organizations (org_name, tax_id, contact_email) VALUES ('Apex Innovations', 'TX-1122', 'info@apex.com');
INSERT INTO projects (project_name, status, budget) VALUES ('Cloud Migration', 'IN_PROGRESS', 500000.00);
INSERT INTO projects (project_name, status, budget) VALUES ('Data Warehouse', 'PLANNING', 250000.00);
INSERT INTO users_profiles (username, department, job_title) VALUES ('jsmith', 'Engineering', 'Senior Developer');
INSERT INTO users_profiles (username, department, job_title) VALUES ('droe', 'Management', 'Project Manager');
INSERT INTO system_logs (log_level, event_message, source_module) VALUES ('INFO', 'System boot sequence initiated', 'CORE');
INSERT INTO system_logs (log_level, event_message, source_module) VALUES ('WARN', 'High memory usage detected', 'MONITOR');
INSERT INTO project_tasks (task_name, priority, is_flagged) VALUES ('Setup Server', 1, FALSE);
INSERT INTO project_tasks (task_name, priority, is_flagged) VALUES ('Cleanup Database', 2, TRUE);
INSERT INTO audit_trails (table_name, operation, performed_by) VALUES ('organizations', 'INSERT', 'system_admin');
INSERT INTO audit_trails (table_name, operation, performed_by) VALUES ('users_profiles', 'INSERT', 'system_admin');
UPDATE organizations SET meta_data = 'Active status confirmed' WHERE org_name = 'Global Tech Solutions';
UPDATE projects SET complexity_score = 8 WHERE project_name = 'Cloud Migration';
UPDATE users_profiles SET internal_rank = 1 WHERE username = 'jsmith';
UPDATE project_tasks SET estimated_hours = 40 WHERE task_name = 'Setup Server';
UPDATE system_logs SET request_id = 'REQ-001' WHERE log_level = 'INFO';