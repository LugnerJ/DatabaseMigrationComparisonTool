DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_assets;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS logs;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT,
    preferences TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES user_profiles(id),
    deadline TIMESTAMP
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role_title VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assets (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    asset_path VARCHAR(512),
    file_size BIGINT,
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE logs (
    id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    message TEXT,
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');

INSERT INTO user_profiles (username, email, department_id) VALUES ('alice_eng', 'alice@company.com', 1);
INSERT INTO user_profiles (username, email, department_id) VALUES ('bob_mkt', 'bob@company.com', 2);
INSERT INTO user_profiles (username, email, department_id) VALUES ('charlie_fin', 'charlie@company.com', 3);

INSERT INTO projects (title, description, budget, start_date, department_id) VALUES ('Cloud Migration', 'Move servers to cloud', 50000.00, '2024-01-01', 1);
INSERT INTO projects (title, description, budget, start_date, department_id) VALUES ('Q1 Campaign', 'Social media blitz', 25000.00, '2024-02-01', 2);

INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Setup VPC', 1, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Database Export', 2, 'Pending');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (2, 'Design Ad Creatives', 1, 'Completed');

INSERT INTO project_members (project_id, user_id, role_title) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, user_id, role_title) VALUES (2, 2, 'Campaign Manager');

INSERT INTO project_assets (project_id, asset_path, file_size) VALUES (1, '/docs/cloud_plan.pdf', 1024500);
INSERT INTO project_assets (project_id, asset_path, file_size) VALUES (2, '/assets/logo.png', 50200);

INSERT INTO logs (log_level, message) VALUES ('INFO', 'Migration started');
INSERT INTO logs (log_level, message) VALUES ('INFO', 'Users created');
INSERT INTO logs (log_level, message) VALUES ('INFO', 'Data populated');
INSERT INTO logs (log_level, message) VALUES ('INFO', 'Permissions granted');
INSERT INTO logs (log_level, message) VALUES ('INFO', 'Migration completed');

ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE logs ADD COLUMN source VARCHAR(100);
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(5, 2);
ALTER TABLE project_assets ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(6, 2);
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE logs ADD COLUMN severity_score INTEGER;
ALTER TABLE user_profiles ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_assets ADD COLUMN checksum VARCHAR(64);
ALTER TABLE logs ADD COLUMN environment VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_ids INTEGER[];
ALTER TABLE project_assets ADD COLUMN mime_type VARCHAR(100);
ALTER TABLE logs ADD COLUMN user_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN access_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN label_color VARCHAR(10);
ALTER TABLE project_assets ADD COLUMN uploaded_by INTEGER;
ALTER TABLE logs ADD COLUMN request_id VARCHAR(64);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assets ADD COLUMN encryption_enabled BOOLEAN;
ALTER TABLE logs ADD COLUMN stack_trace TEXT;
ALTER TABLE user_profiles ADD COLUMN language_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN primary_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE project_assets ADD COLUMN storage_bucket VARCHAR(100);
ALTER TABLE logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE user_profiles ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN progress_pct INTEGER;
ALTER TABLE departments ADD COLUMN has_parking BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN assignee_type VARCHAR(20);
ALTER TABLE project_assets ADD COLUMN expiry_date DATE;
ALTER TABLE logs ADD COLUMN thread_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN profile_picture_url VARCHAR(512);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN site_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE project_assets ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE logs ADD COLUMN event_type VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN automated_task BOOLEAN;
ALTER TABLE project_assets ADD COLUMN access_count INTEGER;
ALTER TABLE logs ADD COLUMN machine_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN skills TEXT;
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_assets ADD COLUMN vendor_ref VARCHAR(100);
ALTER TABLE logs ADD COLUMN payload TEXT;
ALTER TABLE user_profiles ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN quality_score INTEGER;
ALTER TABLE departments ADD COLUMN target_growth_pct INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE project_assets ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE logs ADD COLUMN browser_info VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN current_project_count INTEGER;
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE departments ADD COLUMN capacity_max INTEGER;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE project_assets ADD COLUMN access_token VARCHAR(255);
ALTER TABLE logs ADD COLUMN ip_address VARCHAR(45)