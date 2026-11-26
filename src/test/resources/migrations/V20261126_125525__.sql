DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_read_only;

CREATE TABLE companies (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    tax_id VARCHAR(50) UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE company_departments (
    id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(id),
    name VARCHAR(255) NOT NULL,
    floor_number INTEGER,
    budget_limit NUMERIC(15, 2),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    is_locked BOOLEAN DEFAULT FALSE
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    birth_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(id),
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES system_users(id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES system_users(id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'pending'
);

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;

INSERT INTO companies (name, tax_id) VALUES ('Global Tech Corp', 'TX-99887766');
INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@techcorp.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');
INSERT INTO company_departments (company_id, name, floor_number, budget_limit) VALUES (1, 'Engineering', 5, 500000.00);
INSERT INTO projects (company_id, title, start_date, priority_level) VALUES (1, 'Cloud Migration', '2023-01-01', 5);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_tasks (project_id, title, description, assigned_to, status) VALUES (1, 'Setup DB', 'Initialize production cluster', 1, 'completed');
INSERT INTO project_tasks (project_id, title, description, assigned_to, status) VALUES (1, 'Refactor', 'Clean up legacy code', 1, 'in-progress');
INSERT INTO project_tasks (project_id, title, description, assigned_to, status) VALUES (1, 'Test', 'Run integration suite', 1, 'pending');

ALTER TABLE companies ADD COLUMN region VARCHAR(100);
ALTER TABLE companies ADD COLUMN country_code CHAR(2);
ALTER TABLE companies ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE companies ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN manager_id INTEGER;
ALTER TABLE company_departments ADD COLUMN location_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE company_departments ADD COLUMN maintenance_day VARCHAR(10);
ALTER TABLE system_users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE system_users ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE system_users ADD COLUMN session_token VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN profile_picture_url TEXT;
ALTER TABLE user_profiles ADD COLUMN language_pref VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN notification_pref BOOLEAN;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN client_ref VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN is_active_contributor BOOLEAN;
ALTER TABLE project_members ADD COLUMN performance_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;

UPDATE companies SET region = 'NA', country_code = 'US' WHERE id = 1;
UPDATE system_users SET phone_number = '555-0100', mfa_enabled = TRUE WHERE id = 1;
UPDATE project_tasks SET priority_value = 10, estimated_hours = 40 WHERE status = 'pending';
UPDATE projects SET progress_percentage = 25, budget_total = 100000.00 WHERE id = 1;

INSERT INTO system_users (username, email) VALUES ('temp_worker', 'temp@corp.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'Temporary', 'Worker');
INSERT INTO project_members (project_id, user_id, role_name, hours_allocated) VALUES (1, 2, 'Developer', 20);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Documentation', 2, 10);