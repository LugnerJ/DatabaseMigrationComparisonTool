DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_configurations;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users_auth;
DROP USER IF EXISTS application_service;
DROP USER IF EXISTS reporting_analyst;

CREATE TABLE companies (
    company_id INT PRIMARY KEY,
    company_name TEXT NOT NULL,
    tax_identifier TEXT NOT NULL,
    founded_date DATE DEFAULT CURRENT_DATE,
    active_status BOOLEAN DEFAULT TRUE,
    region_code TEXT DEFAULT 'US'
);

CREATE TABLE company_departments (
    department_id INT PRIMARY KEY,
    company_id INT NOT NULL,
    department_name TEXT NOT NULL,
    budget_limit NUMERIC(15, 2),
    is_operational BOOLEAN DEFAULT TRUE,
    CONSTRAINT fk_company FOREIGN KEY (company_id) REFERENCES companies(company_id)
);

CREATE TABLE users_auth (
    user_id INT PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    password_hash TEXT DEFAULT 'iAmAHighlySecure!Password!1',
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    account_status TEXT DEFAULT 'active'
);

CREATE TABLE user_profiles (
    profile_id INT PRIMARY KEY,
    user_id INT UNIQUE NOT NULL,
    first_name TEXT,
    last_name TEXT,
    email_address TEXT,
    phone_number TEXT,
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES users_auth(user_id)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    department_id INT NOT NULL,
    project_name TEXT NOT NULL,
    start_date DATE,
    estimated_end_date DATE,
    priority_level INT DEFAULT 1,
    project_metadata TEXT,
    CONSTRAINT fk_dept FOREIGN KEY (department_id) REFERENCES company_departments(department_id)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT NOT NULL,
    user_id INT NOT NULL,
    role_description TEXT,
    joined_date DATE DEFAULT CURRENT_DATE,
    CONSTRAINT fk_proj FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_usr FOREIGN KEY (user_id) REFERENCES users_auth(user_id)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT NOT NULL,
    task_description TEXT,
    status_code TEXT DEFAULT 'pending',
    due_date TIMESTAMP,
    assigned_user_id INT,
    CONSTRAINT fk_task_proj FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_task_usr FOREIGN KEY (assigned_user_id) REFERENCES users_auth(user_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_name TEXT,
    action_performed TEXT,
    target_table TEXT,
    affected_rows INT
);

CREATE TABLE system_configurations (
    config_key TEXT PRIMARY KEY,
    config_value TEXT,
    description TEXT,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_service WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_service;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_analyst;

INSERT INTO companies (company_id, company_name, tax_identifier) VALUES (1, 'Global Tech Corp', 'TAX-1001');
INSERT INTO company_departments (department_id, company_id, department_name) VALUES (1, 1, 'Engineering');
INSERT INTO users_auth (user_id, username) VALUES (1, 'admin_user');
INSERT INTO user_profiles (profile_id, user_id, first_name) VALUES (1, 1, 'Admin');
INSERT INTO projects (project_id, department_id, project_name) VALUES (1, 1, 'System Migration');
INSERT INTO project_members (member_id, project_id, user_id) VALUES (1, 1, 1);
INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (1, 1, 'Initial Setup');
INSERT INTO audit_logs (actor_name, action_performed, target_table, affected_rows) VALUES ('admin', 'INIT', 'ALL', 1);
INSERT INTO system_configurations (config_key, config_value) VALUES ('env', 'production');

ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE users_auth ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE companies ADD COLUMN website_url TEXT;
ALTER TABLE company_departments ADD COLUMN location_site TEXT;
ALTER TABLE user_profiles ADD COLUMN internal_id TEXT;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INT DEFAULT 5;
ALTER TABLE audit_logs ADD COLUMN severity_level INT DEFAULT 1;
ALTER TABLE system_configurations ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;

INSERT INTO audit_logs (actor_name, action_performed, target_table, affected_rows) VALUES ('system', 'ALTER', 'projects', 1);
INSERT INTO audit_logs (actor_name, action_performed, target_table, affected_rows) VALUES ('system', 'ALTER', 'users_auth', 1);
INSERT INTO audit_logs (actor_name, action_performed, target_table, affected_rows) VALUES ('system', 'ALTER', 'companies', 1);
INSERT INTO audit_logs (actor_name, action_performed, target_table, affected_rows) VALUES ('system', 'ALTER', 'company_departments', 1);
INSERT INTO audit_logs (actor_name, action_performed, target_table, affected_rows) VALUES ('system', 'ALTER', 'user_profiles', 1);
INSERT INTO audit_logs (actor_name, action_performed, target_table, affected_rows) VALUES ('system', 'ALTER', 'project_tasks', 1);
INSERT INTO audit_logs (actor_name, action_performed, target_table, affected_rows) VALUES ('system', 'ALTER', 'audit_logs', 1);
INSERT INTO audit_logs (actor_name, action_performed, target_table, affected_rows) VALUES ('system', 'ALTER', 'system_configurations', 1);

UPDATE projects SET progress_percentage = 10 WHERE project_id = 1;
UPDATE users_auth SET account_status = 'verified' WHERE user_id = 1;
UPDATE companies SET website_url = 'https://globaltech.example' WHERE company_id = 1;
UPDATE company_departments SET location_site = 'Building A' WHERE department_id = 1;
UPDATE user_profiles SET internal_id = 'EMP-001' WHERE profile_id = 1;
UPDATE project_tasks SET difficulty_rating = 8 WHERE task_id = 1;
UPDATE audit_logs SET severity_level = 2 WHERE log_id = 1;
UPDATE system_configurations SET is_locked = TRUE WHERE config_key = 'env';

INSERT INTO audit_logs (actor_name, action_performed, target_table, affected_rows) VALUES ('admin', 'UPDATE', 'projects', 1);
INSERT INTO audit_logs (actor_name, action_performed, target_table, affected_rows) VALUES ('admin', 'UPDATE', 'users_auth', 1);
INSERT INTO audit_logs (actor_name, action_performed, target_table, affected_rows) VALUES ('admin', 'UPDATE', 'companies', 1);
INSERT INTO audit_logs (actor_name, action_performed, target_table, affected_rows) VALUES ('admin', 'UPDATE', 'company_departments', 1);
INSERT INTO audit_logs (actor_name, action_performed, target_table, affected_rows) VALUES ('admin', 'UPDATE', 'user_profiles', 1);
INSERT INTO audit_logs (actor_name, action_performed, target_table, affected_rows) VALUES ('admin', 'UPDATE', 'project_tasks', 1);
INSERT INTO audit_logs (actor_name, action_performed, target_table, affected_rows) VALUES ('admin', 'UPDATE', 'audit_logs', 1);
INSERT INTO audit_logs (actor_name, action_performed, target_table, affected_rows) VALUES ('admin', 'UPDATE', 'system_configurations', 1);

INSERT INTO audit_logs (actor_name, action_performed, target_table, affected_rows) VALUES ('migration', 'FINALIZE', 'SCHEMA', 0);