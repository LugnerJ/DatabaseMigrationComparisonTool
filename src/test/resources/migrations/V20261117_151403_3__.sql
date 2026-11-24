DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS project_manager;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    bio TEXT
);

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    founded_date DATE
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    department_name VARCHAR(255)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(department_id),
    project_name VARCHAR(255),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES system_users(user_id),
    task_description TEXT,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON companies TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_admin;

GRANT SELECT ON system_users TO project_manager;
GRANT SELECT ON projects TO project_manager;
GRANT SELECT ON project_tasks TO project_manager;
GRANT SELECT ON project_members TO project_manager;

INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO companies (company_name, founded_date) VALUES ('Tech Corp', '2000-01-01');
INSERT INTO company_departments (company_id, department_name) VALUES (1, 'Engineering');
INSERT INTO projects (department_id, project_name, budget, start_date) VALUES (1, 'Cloud Migration', 500000.00, '2023-01-01');
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority, status) VALUES (1, 1, 'Setup Database', 1, 'In Progress');
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority, status) VALUES (1, 1, 'Configure Networking', 2, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority, status) VALUES (1, 1, 'Security Review', 1, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority, status) VALUES (1, 1, 'Documentation', 3, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority, status) VALUES (1, 1, 'Load Testing', 2, 'Pending');

ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE companies ADD COLUMN location VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;

UPDATE project_tasks SET estimated_hours = 10, actual_hours = 2 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 20, actual_hours = 0 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 40, actual_hours = 0 WHERE task_id = 3;
UPDATE project_tasks SET estimated_hours = 5, actual_hours = 0 WHERE task_id = 4;
UPDATE project_tasks SET estimated_hours = 15, actual_hours = 0 WHERE task_id = 5;

ALTER TABLE system_users ADD COLUMN department_id INTEGER REFERENCES company_departments(department_id);
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE companies ADD COLUMN industry VARCHAR(100);

INSERT INTO system_users (username, email) VALUES ('dev_one', 'dev1@corp.com');
INSERT INTO system_users (username, email) VALUES ('dev_two', 'dev2@corp.com');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Tester');

ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE company_departments ADD COLUMN manager_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER REFERENCES system_users(user_id);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;

UPDATE project_tasks SET created_by = 1;
UPDATE projects SET manager_id = 1;
UPDATE company_departments SET manager_id = 1;

ALTER TABLE system_users ADD COLUMN access_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN deadline TIMESTAMP WITH TIME ZONE;
ALTER TABLE companies ADD COLUMN website_url VARCHAR(255);

UPDATE system_users SET access_level = 'super' WHERE username = 'admin_user';
UPDATE system_users SET access_level = 'user' WHERE username IN ('dev_one', 'dev_two');

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO service_admin;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO project_manager;