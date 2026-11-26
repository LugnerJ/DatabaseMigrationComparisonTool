DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS organization_departments;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_read;

CREATE TABLE organization_departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    department_id INTEGER REFERENCES organization_departments(department_id),
    role_level INTEGER DEFAULT 1,
    last_login TIMESTAMP,
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES user_profiles(user_id),
    start_date DATE NOT NULL,
    deadline DATE,
    status VARCHAR(50),
    metadata TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    assigned_role VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(500) NOT NULL,
    priority INTEGER DEFAULT 3,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES user_profiles(user_id)
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    event_message TEXT,
    severity INTEGER,
    logged_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;

INSERT INTO organization_departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO organization_departments (name, code, budget) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO organization_departments (name, code, budget) VALUES ('Operations', 'OPS', 250000.00);
INSERT INTO organization_departments (name, code, budget) VALUES ('Marketing', 'MKT', 300000.00);
INSERT INTO organization_departments (name, code, budget) VALUES ('Finance', 'FIN', 150000.00);

INSERT INTO user_profiles (username, email, department_id) VALUES ('alice_dev', 'alice@company.com', 1);
INSERT INTO user_profiles (username, email, department_id) VALUES ('bob_mgr', 'bob@company.com', 1);
INSERT INTO user_profiles (username, email, department_id) VALUES ('charlie_hr', 'charlie@company.com', 2);
INSERT INTO user_profiles (username, email, department_id) VALUES ('diana_ops', 'diana@company.com', 3);
INSERT INTO user_profiles (username, email, department_id) VALUES ('edward_mkt', 'edward@company.com', 4);

INSERT INTO projects (title, manager_id, start_date, status) VALUES ('Cloud Migration', 2, '2023-01-01', 'Active');
INSERT INTO projects (title, manager_id, start_date, status) VALUES ('Internal Audit', 3, '2023-02-15', 'Pending');
INSERT INTO projects (title, manager_id, start_date, status) VALUES ('Q3 Marketing Campaign', 5, '2023-03-01', 'In Progress');

INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Server Provisioning', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Database Configuration', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (2, 'Review Records', 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (3, 'Content Creation', 5);

INSERT INTO system_logs (event_type, event_message, severity) VALUES ('INFO', 'Database initialization complete', 1);
INSERT INTO system_logs (event_type, event_message, severity) VALUES ('WARN', 'High memory usage detected', 2);

ALTER TABLE organization_departments ADD COLUMN location_code VARCHAR(5);
ALTER TABLE user_profiles ADD COLUMN internal_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE system_logs ADD COLUMN source_module VARCHAR(50);

UPDATE organization_departments SET location_code = 'US-E' WHERE code = 'ENG';
UPDATE organization_departments SET location_code = 'US-W' WHERE code = 'HR';
UPDATE organization_departments SET location_code = 'EU-N' WHERE code = 'OPS';
UPDATE organization_departments SET location_code = 'EU-S' WHERE code = 'MKT';
UPDATE organization_departments SET location_code = 'US-C' WHERE code = 'FIN';

UPDATE user_profiles SET internal_phone = '555-0101' WHERE username = 'alice_dev';
UPDATE user_profiles SET internal_phone = '555-0102' WHERE username = 'bob_mgr';
UPDATE user_profiles SET internal_phone = '555-0103' WHERE username = 'charlie_hr';
UPDATE user_profiles SET internal_phone = '555-0104' WHERE username = 'diana_ops';
UPDATE user_profiles SET internal_phone = '555-0105' WHERE username = 'edward_mkt';

UPDATE projects SET priority_level = 2 WHERE title = 'Cloud Migration';
UPDATE projects SET priority_level = 3 WHERE title = 'Internal Audit';
UPDATE projects SET priority_level = 1 WHERE title = 'Q3 Marketing Campaign';

UPDATE project_tasks SET deadline_date = '2023-12-31' WHERE task_name = 'Server Provisioning';
UPDATE project_tasks SET deadline_date = '2023-11-30' WHERE task_name = 'Database Configuration';
UPDATE project_tasks SET deadline_date = '2023-10-15' WHERE task_name = 'Review Records';
UPDATE project_tasks SET deadline_date = '2023-09-20' WHERE task_name = 'Content Creation';

UPDATE system_logs SET source_module = 'AUTH_MODULE' WHERE event_type = 'INFO';
UPDATE system_logs SET source_module = 'MONITORING_MODULE' WHERE event_type = 'WARN';

INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (1, 1, 'Developer');
INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (1, 2, 'Project Manager');
INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (2, 3, 'Lead Auditor');
INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (3, 5, 'Campaign Lead');

INSERT INTO system_logs (event_type, event_message, severity, source_module) VALUES ('DEBUG', 'Migration script finished successfully', 0, 'DB_MIG');