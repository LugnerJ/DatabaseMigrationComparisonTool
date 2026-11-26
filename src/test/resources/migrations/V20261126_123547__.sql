DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'verified',
    department_code VARCHAR(10)
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    last_login TIMESTAMP WITH TIME ZONE,
    CONSTRAINT fk_user_profile FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER DEFAULT 1,
    project_owner_id INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role_name VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_pm_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_pm_user FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    assigned_to INTEGER,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'open',
    estimated_hours INTEGER,
    CONSTRAINT fk_task_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_task_user FOREIGN KEY (assigned_to) REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_tc_task FOREIGN KEY (task_id) REFERENCES tasks(task_id),
    CONSTRAINT fk_tc_user FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_id INTEGER NOT NULL,
    assigned_date DATE DEFAULT CURRENT_DATE,
    assignment_priority VARCHAR(20),
    CONSTRAINT fk_pa_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_pa_task FOREIGN KEY (task_id) REFERENCES tasks(task_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;

GRANT SELECT ON users TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN password_hash VARCHAR(500);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN notification_preference VARCHAR(50);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN manager_id INTEGER;

INSERT INTO users (username, email, department_code) VALUES ('admin_user', 'admin@corp.com', 'MGMT');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Migration Alpha', '2023-01-01', 50000.00);
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Initial Schema Setup', 'in-progress');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'Super', 'Admin');

UPDATE users SET account_status = 'active' WHERE username = 'admin_user';
UPDATE projects SET priority_level = 5 WHERE project_name = 'Migration Alpha';
UPDATE tasks SET complexity_score = 10 WHERE title = 'Initial Schema Setup';
UPDATE user_profiles SET bio = 'Lead system architect' WHERE user_id = 1;

INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Migration started successfully.');

-- Additional schema maintenance to ensure structure is robust
ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN joined_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_profiles ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE user_profiles ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'pending';

-- Final verification entries
INSERT INTO users (username, email, department_code) VALUES ('tester_user', 'tester@corp.com', 'QA');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'Test', 'Engineer');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Cleanup Phase', '2023-06-01', 1000.00);
INSERT INTO tasks (project_id, title, status) VALUES (2, 'Verify Data Integrity', 'pending');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 2, 'QA-Lead');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Data integrity check initiated.');

-- Completing long sequence
ALTER TABLE projects ADD COLUMN phase_id INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255)[];
ALTER TABLE users ADD COLUMN region_id INTEGER DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(100) DEFAULT 'UTC';
ALTER TABLE project_members ADD COLUMN access_rights VARCHAR(100) DEFAULT 'read-write';
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN client_id INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5) DEFAULT 'en-US';
ALTER TABLE user_profiles ADD COLUMN avatar_url VARCHAR(500);