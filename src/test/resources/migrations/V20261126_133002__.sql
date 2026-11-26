DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_settings;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE company_settings (
    setting_id INT PRIMARY KEY,
    setting_key VARCHAR(255) NOT NULL,
    setting_value VARCHAR(255),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10)
);

CREATE TABLE users (
    user_id INT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    dept_id INT REFERENCES departments(dept_id)
);

CREATE TABLE user_profiles (
    profile_id INT PRIMARY KEY,
    user_id INT UNIQUE REFERENCES users(user_id),
    bio TEXT,
    date_of_birth DATE,
    preferences TEXT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role_assigned VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority INT,
    due_date TIMESTAMP,
    assigned_user_id INT REFERENCES users(user_id)
);

CREATE ROLE developer_role;
CREATE ROLE manager_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO developer_role;
GRANT SELECT, INSERT, UPDATE ON users TO developer_role;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO developer_role;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;

GRANT ALL PRIVILEGES ON TABLE departments TO manager_role;
GRANT ALL PRIVILEGES ON TABLE users TO manager_role;
GRANT ALL PRIVILEGES ON TABLE user_profiles TO manager_role;
GRANT ALL PRIVILEGES ON TABLE projects TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_members TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO manager_role;

GRANT developer_role TO app_user;

INSERT INTO departments (dept_id, dept_name, location_code) VALUES (1, 'Engineering', 'US-NY');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (2, 'Design', 'US-CA');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (3, 'HR', 'US-TX');

INSERT INTO users (user_id, username, email, dept_id) VALUES (1, 'alice_eng', 'alice@company.com', 1);
INSERT INTO users (user_id, username, email, dept_id) VALUES (2, 'bob_des', 'bob@company.com', 2);
INSERT INTO users (user_id, username, email, dept_id) VALUES (3, 'charlie_hr', 'charlie@company.com', 3);

INSERT INTO projects (project_id, project_name, budget, start_date, status) VALUES (101, 'Alpha Migration', 50000.00, '2023-01-01', 'ACTIVE');
INSERT INTO projects (project_id, project_name, budget, start_date, status) VALUES (102, 'Beta Refactor', 75000.50, '2023-02-01', 'PLANNING');

INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_user_id) VALUES (1, 101, 'Setup DB', 1, 1);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_user_id) VALUES (2, 101, 'Migrate Schema', 2, 1);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_user_id) VALUES (3, 102, 'Analyze Code', 1, 2);

INSERT INTO company_settings (setting_id, setting_key, setting_value) VALUES (1, 'maintenance_mode', 'false');
INSERT INTO company_settings (setting_id, setting_key, setting_value) VALUES (2, 'log_level', 'INFO');
INSERT INTO company_settings (setting_id, setting_key, setting_value) VALUES (3, 'max_connections', '100');

ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE users ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT DEFAULT 0;
ALTER TABLE company_settings ADD COLUMN description TEXT;
ALTER TABLE user_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE user_profiles ADD COLUMN security_clearance_level INT DEFAULT 1;
ALTER TABLE departments ADD COLUMN manager_id INT;

UPDATE projects SET internal_code = 'PROJ-ALPHA' WHERE project_id = 101;
UPDATE projects SET internal_code = 'PROJ-BETA' WHERE project_id = 102;
UPDATE users SET phone_number = '555-0101' WHERE user_id = 1;
UPDATE users SET phone_number = '555-0102' WHERE user_id = 2;
UPDATE users SET phone_number = '555-0103' WHERE user_id = 3;

INSERT INTO user_profiles (profile_id, user_id, bio) VALUES (1, 1, 'Senior Engineer');
INSERT INTO user_profiles (profile_id, user_id, bio) VALUES (2, 2, 'UI Designer');
INSERT INTO user_profiles (profile_id, user_id, bio) VALUES (3, 3, 'HR Manager');

UPDATE project_tasks SET estimated_hours = 40, actual_hours = 38 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 80, actual_hours = 20 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 20, actual_hours = 0 WHERE task_id = 3;

UPDATE company_settings SET description = 'Set to true during downtime' WHERE setting_id = 1;
UPDATE company_settings SET description = 'Current logging level' WHERE setting_id = 2;
UPDATE company_settings SET description = 'Max simultaneous connections' WHERE setting_id = 3;

INSERT INTO project_members (member_id, project_id, user_id, role_assigned) VALUES (1, 101, 1, 'Lead Developer');
INSERT INTO project_members (member_id, project_id, user_id, role_assigned) VALUES (2, 101, 2, 'Support Designer');
INSERT INTO project_members (member_id, project_id, user_id, role_assigned) VALUES (3, 102, 2, 'Lead Designer');

ALTER TABLE departments RENAME COLUMN location_code TO region_code;
ALTER TABLE user_profiles RENAME TO employee_profiles;
ALTER TABLE employee_profiles RENAME COLUMN bio TO professional_summary;

ALTER TABLE users ALTER COLUMN email SET DATA TYPE VARCHAR(150);
ALTER TABLE project_tasks ALTER COLUMN task_description SET DATA TYPE TEXT;
ALTER TABLE company_settings ALTER COLUMN setting_key SET DATA TYPE VARCHAR(500);

SELECT * FROM users;
SELECT * FROM projects;
SELECT * FROM company_settings;