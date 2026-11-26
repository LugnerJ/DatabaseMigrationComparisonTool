DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS guest_user;

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(150) NOT NULL,
    location_code VARCHAR(10),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INT REFERENCES company_departments(dept_id),
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    priority INT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES user_profiles(user_id),
    role_assignment VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INT REFERENCES user_profiles(user_id),
    status VARCHAR(20)
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_payload TEXT,
    logged_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER guest_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO service_admin;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, project_members TO project_manager;
GRANT SELECT ON user_profiles, company_departments TO guest_user;

INSERT INTO company_departments (dept_name, location_code, budget) VALUES ('Engineering', 'NYC', 500000.00);
INSERT INTO company_departments (dept_name, location_code, budget) VALUES ('Marketing', 'LA', 250000.00);
INSERT INTO user_profiles (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO user_profiles (username, email) VALUES ('pm_user', 'pm@corp.com');
INSERT INTO projects (dept_id, project_name, start_date, priority) VALUES (1, 'Database Migration', '2024-01-01', 1);
INSERT INTO project_members (project_id, user_id, role_assignment) VALUES (1, 2, 'Lead');
INSERT INTO project_tasks (project_id, task_description, assigned_to, status) VALUES (1, 'Clean schema', 2, 'In Progress');
INSERT INTO project_tasks (project_id, task_description, assigned_to, status) VALUES (1, 'Run Migration', 2, 'Pending');
INSERT INTO system_logs (event_type, event_payload) VALUES ('INIT', 'System initialized successfully');

ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN last_login TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN department_id INT;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE company_departments ADD COLUMN manager_id INT;
ALTER TABLE system_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE project_members ADD COLUMN joined_at DATE;
ALTER TABLE projects RENAME COLUMN priority TO importance_score;
ALTER TABLE user_profiles RENAME COLUMN is_active TO status_active;
ALTER TABLE company_departments RENAME COLUMN budget TO annual_budget;

INSERT INTO system_logs (event_type, event_payload, severity_level) VALUES ('CONFIG_CHANGE', 'Renamed columns for production', 'INFO');
INSERT INTO system_logs (event_type, event_payload, severity_level) VALUES ('USER_ADD', 'Added service_admin', 'WARN');
INSERT INTO system_logs (event_type, event_payload, severity_level) VALUES ('USER_ADD', 'Added project_manager', 'WARN');
INSERT INTO system_logs (event_type, event_payload, severity_level) VALUES ('USER_ADD', 'Added guest_user', 'WARN');
INSERT INTO system_logs (event_type, event_payload, severity_level) VALUES ('TABLE_MOD', 'Added version_number to projects', 'INFO');
INSERT INTO system_logs (event_type, event_payload, severity_level) VALUES ('TABLE_MOD', 'Added is_archived to projects', 'INFO');
INSERT INTO system_logs (event_type, event_payload, severity_level) VALUES ('TABLE_MOD', 'Added last_login to user_profiles', 'INFO');
INSERT INTO system_logs (event_type, event_payload, severity_level) VALUES ('TABLE_MOD', 'Added department_id to user_profiles', 'INFO');
INSERT INTO system_logs (event_type, event_payload, severity_level) VALUES ('TABLE_MOD', 'Added due_date to project_tasks', 'INFO');
INSERT INTO system_logs (event_type, event_payload, severity_level) VALUES ('TABLE_MOD', 'Added estimated_hours to project_tasks', 'INFO');
INSERT INTO system_logs (event_type, event_payload, severity_level) VALUES ('TABLE_MOD', 'Added manager_id to company_departments', 'INFO');
INSERT INTO system_logs (event_type, event_payload, severity_level) VALUES ('TABLE_MOD', 'Added severity_level to system_logs', 'INFO');
INSERT INTO system_logs (event_type, event_payload, severity_level) VALUES ('TABLE_MOD', 'Added joined_at to project_members', 'INFO');
INSERT INTO system_logs (event_type, event_payload, severity_level) VALUES ('TABLE_MOD', 'Renamed priority to importance_score', 'INFO');
INSERT INTO system_logs (event_type, event_payload, severity_level) VALUES ('TABLE_MOD', 'Renamed is_active to status_active', 'INFO');
INSERT INTO system_logs (event_type, event_payload, severity_level) VALUES ('TABLE_MOD', 'Renamed budget to annual_budget', 'INFO');
INSERT INTO system_logs (event_type, event_payload, severity_level) VALUES ('COMPLETED', 'Migration sequence finalized', 'SUCCESS');