DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE system_users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    account_status VARCHAR(50) DEFAULT 'active',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id INTEGER PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    preferences TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON system_users TO application_manager;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO application_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_manager;

GRANT SELECT ON system_users TO data_analyst;
GRANT SELECT ON user_profiles TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO system_users (user_id, username, email) VALUES (1, 'admin_user', 'admin@example.com');
INSERT INTO system_users (user_id, username, email) VALUES (2, 'dev_user', 'dev@example.com');
INSERT INTO system_users (user_id, username, email) VALUES (3, 'analyst_user', 'analyst@example.com');

INSERT INTO user_profiles (profile_id, user_id, first_name, last_name) VALUES (1, 1, 'John', 'Doe');
INSERT INTO user_profiles (profile_id, user_id, first_name, last_name) VALUES (2, 2, 'Jane', 'Smith');
INSERT INTO user_profiles (profile_id, user_id, first_name, last_name) VALUES (3, 3, 'Alan', 'Turing');

INSERT INTO projects (project_id, project_name, budget) VALUES (101, 'Alpha Development', 50000.00);
INSERT INTO projects (project_id, project_name, budget) VALUES (102, 'Beta Research', 75000.50);

INSERT INTO project_tasks (task_id, project_id, task_description, priority) VALUES (1001, 101, 'Database Schema Setup', 1);
INSERT INTO project_tasks (task_id, project_id, task_description, priority) VALUES (1002, 101, 'API Implementation', 2);
INSERT INTO project_tasks (task_id, project_id, task_description, priority) VALUES (1003, 102, 'Data Cleaning', 1);

INSERT INTO project_assignments (assignment_id, user_id, task_id) VALUES (1, 1, 1001);
INSERT INTO project_assignments (assignment_id, user_id, task_id) VALUES (2, 2, 1002);
INSERT INTO project_assignments (assignment_id, user_id, task_id) VALUES (3, 3, 1003);

ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20) DEFAULT 'pending';
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER;

INSERT INTO system_users (user_id, username, email, phone_number) VALUES (4, 'manager_user', 'manager@example.com', '555-0101');
INSERT INTO system_users (user_id, username, email, phone_number) VALUES (5, 'guest_user', 'guest@example.com', '555-0102');
INSERT INTO user_profiles (profile_id, user_id, first_name, last_name, bio) VALUES (4, 4, 'Robert', 'Brown', 'Project Manager');
INSERT INTO user_profiles (profile_id, user_id, first_name, last_name, bio) VALUES (5, 5, 'Guest', 'Account', 'Temporary Access');

ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(20) DEFAULT 'untested';
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE system_users ADD COLUMN department_id INTEGER;
ALTER TABLE system_users ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN linkedin_url VARCHAR(255);

UPDATE projects SET manager_id = 4 WHERE project_id = 101;
UPDATE projects SET manager_id = 4 WHERE project_id = 102;
UPDATE project_tasks SET complexity_score = 5 WHERE task_id = 1001;
UPDATE project_tasks SET complexity_score = 8 WHERE task_id = 1002;
UPDATE project_tasks SET complexity_score = 3 WHERE task_id = 1003;

ALTER TABLE project_tasks ADD COLUMN created_by_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE system_users ADD COLUMN hire_date DATE;
ALTER TABLE system_users ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(20) DEFAULT 'private';
ALTER TABLE projects ADD COLUMN storage_bucket_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN profile_picture_path VARCHAR(500);
ALTER TABLE user_profiles ADD COLUMN education_history TEXT;

INSERT INTO project_tasks (task_id, project_id, task_description, priority, created_by_id) VALUES (1004, 101, 'Unit Testing', 1, 2);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, created_by_id) VALUES (1005, 102, 'Report Generation', 2, 3);

ALTER TABLE project_assignments ADD COLUMN audit_trail TEXT;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20) DEFAULT 'read';
ALTER TABLE system_users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE system_users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN tags TEXT;

ALTER TABLE system_users ADD COLUMN language_preference VARCHAR(10) DEFAULT 'en';
ALTER TABLE system_users ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'light';
ALTER TABLE projects ADD COLUMN base_currency VARCHAR(5) DEFAULT 'USD';
ALTER TABLE projects ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';