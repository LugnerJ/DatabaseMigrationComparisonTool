DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP TABLE IF EXISTS access_logs;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS db_admin_user;

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    founded_year INTEGER,
    hq_city TEXT,
    tax_id TEXT UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    dept_name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    head_of_dept TEXT,
    location_code TEXT
);

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES system_users(user_id),
    first_name TEXT,
    last_name TEXT,
    phone_number TEXT,
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_assigned TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    priority INTEGER,
    deadline TIMESTAMP,
    description TEXT
);

CREATE TABLE access_logs (
    log_id SERIAL PRIMARY KEY,
    user_id INTEGER,
    access_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address TEXT,
    action_performed TEXT
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE USER db_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON companies TO manager_role;
GRANT SELECT, INSERT, UPDATE ON company_departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON companies TO analyst_role;
GRANT SELECT ON company_departments TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT ON access_logs TO analyst_role;

ALTER TABLE companies ADD COLUMN region_code TEXT;
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_to TEXT;
ALTER TABLE access_logs ADD COLUMN successful BOOLEAN;

INSERT INTO companies (name, founded_year, hq_city, tax_id) VALUES ('Global Tech', 2010, 'New York', 'TX-9988');
INSERT INTO companies (name, founded_year, hq_city, tax_id) VALUES ('Data Solutions', 2015, 'San Francisco', 'TX-4433');
INSERT INTO company_departments (company_id, dept_name, budget, head_of_dept) VALUES (1, 'Engineering', 5000000.00, 'Alice Smith');
INSERT INTO company_departments (company_id, dept_name, budget, head_of_dept) VALUES (2, 'Analytics', 2000000.00, 'Bob Jones');
INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO system_users (username, email) VALUES ('analyst_user', 'analyst@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'Data', 'Analyst');
INSERT INTO projects (company_id, project_name, status) VALUES (1, 'Cloud Migration', 'IN_PROGRESS');
INSERT INTO projects (company_id, project_name, status) VALUES (2, 'Market Research', 'PLANNED');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Setup DB', 1, 'Install PostgreSQL 16');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (2, 'Clean Data', 2, 'Remove null records');
INSERT INTO access_logs (user_id, ip_address, action_performed, successful) VALUES (1, '192.168.1.1', 'LOGIN', TRUE);
INSERT INTO access_logs (user_id, ip_address, action_performed, successful) VALUES (2, '192.168.1.2', 'QUERY_TABLES', TRUE);

INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (2, 2, 'Junior');

UPDATE companies SET region_code = 'US-EAST' WHERE hq_city = 'New York';
UPDATE companies SET region_code = 'US-WEST' WHERE hq_city = 'San Francisco';
UPDATE projects SET progress_percentage = 50 WHERE project_name = 'Cloud Migration';
UPDATE projects SET progress_percentage = 10 WHERE project_name = 'Market Research';
UPDATE project_tasks SET assigned_to = 'Alice Smith' WHERE task_name = 'Setup DB';
UPDATE project_tasks SET assigned_to = 'Bob Jones' WHERE task_name = 'Clean Data';
UPDATE company_departments SET floor_number = 10 WHERE dept_name = 'Engineering';
UPDATE company_departments SET floor_number = 5 WHERE dept_name = 'Analytics';

CREATE TABLE audit_trail (
    id SERIAL PRIMARY KEY,
    event_type TEXT,
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

INSERT INTO audit_trail (event_type, details) VALUES ('MIGRATION_START', 'Initializing standard database setup');
INSERT INTO audit_trail (event_type, details) VALUES ('MIGRATION_END', 'Setup completed successfully');

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO db_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO db_admin_user;

CREATE TABLE feedback (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    message TEXT,
    rating INTEGER
);

INSERT INTO feedback (user_id, message, rating) VALUES (1, 'System performs well', 5);
INSERT INTO feedback (user_id, message, rating) VALUES (2, 'Good, but needs more reports', 4);

CREATE TABLE system_config (
    config_key TEXT PRIMARY KEY,
    config_value TEXT
);

INSERT INTO system_config (config_key, config_value) VALUES ('env', 'production');
INSERT INTO system_config (config_key, config_value) VALUES ('version', '1.0.0');

CREATE TABLE feature_toggles (
    feature_name TEXT PRIMARY KEY,
    is_enabled BOOLEAN
);

INSERT INTO feature_toggles (feature_name, is_enabled) VALUES ('reporting_module', TRUE);
INSERT INTO feature_toggles (feature_name, is_enabled) VALUES ('beta_testing', FALSE);

CREATE TABLE contact_info (
    id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    email TEXT,
    phone TEXT
);

INSERT INTO contact_info (company_id, email, phone) VALUES (1, 'contact@globaltech.com', '555-0100');
INSERT INTO contact_info (company_id, email, phone) VALUES (2, 'info@datasolutions.com', '555-0200');

CREATE TABLE monthly_stats (
    stat_id SERIAL PRIMARY KEY,
    year INTEGER,
    month INTEGER,
    value INTEGER
);

INSERT INTO monthly_stats (year, month, value) VALUES (2023, 12, 150);
INSERT INTO monthly_stats (year, month, value) VALUES (2024, 1, 200);

CREATE TABLE internal_notes (
    note_id SERIAL PRIMARY KEY,
    note_body TEXT,
    created_by TEXT
);

INSERT INTO internal_notes (note_body, created_by) VALUES ('Ensure backups are running', 'admin_user');
INSERT INTO internal_notes (note_body, created_by) VALUES ('Update documentation', 'analyst_user')