DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_user;

CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE profiles (
    profile_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    bio TEXT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    profile_id INTEGER REFERENCES profiles(profile_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES profiles(profile_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

INSERT INTO departments (department_id, name, budget) VALUES (1, 'Engineering', 500000.00);
INSERT INTO departments (department_id, name, budget) VALUES (2, 'Marketing', 250000.00);
INSERT INTO profiles (profile_id, username, email, bio) VALUES (1, 'admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO profiles (profile_id, username, email, bio) VALUES (2, 'dev_user', 'dev@example.com', 'Lead Developer');
INSERT INTO projects (project_id, department_id, title) VALUES (1, 1, 'Core Migration');
INSERT INTO project_members (member_id, project_id, profile_id, role) VALUES (1, 1, 2, 'Lead');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name) VALUES (1, 1, 2, 'Setup Schema');

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_user;

ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'private';
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;

ALTER TABLE profiles ADD COLUMN last_login TIMESTAMP;
ALTER TABLE profiles ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE profiles ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'light';
ALTER TABLE profiles ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE profiles ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;

ALTER TABLE project_tasks ADD COLUMN estimated_hours DECIMAL(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours DECIMAL(10, 2);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN difficulty_level INTEGER;

ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN founding_year INTEGER;
ALTER TABLE departments ADD COLUMN headquarters_city VARCHAR(100);

ALTER TABLE project_members ADD COLUMN hours_allocated DECIMAL(10, 2);
ALTER TABLE project_members ADD COLUMN vacation_days_available INTEGER;
ALTER TABLE project_members ADD COLUMN manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN is_part_time BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN primary_skill VARCHAR(100);

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, difficulty_level) VALUES (2, 1, 1, 'Cleanup', 3);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, difficulty_level) VALUES (3, 1, 2, 'Validation', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, difficulty_level) VALUES (4, 1, 1, 'Deploy', 5);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, difficulty_level) VALUES (5, 1, 2, 'Post-Migration Audit', 4);

UPDATE projects SET progress_percentage = 10 WHERE project_id = 1;
UPDATE profiles SET last_login = CURRENT_TIMESTAMP WHERE profile_id = 1;
UPDATE departments SET office_location = 'New York' WHERE department_id = 1;

REVOKE ALL ON TABLE project_tasks FROM service_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO service_user;