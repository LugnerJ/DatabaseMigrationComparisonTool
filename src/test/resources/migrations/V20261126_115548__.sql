DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    bio TEXT,
    profile_color VARCHAR(7),
    notification_preference BOOLEAN DEFAULT FALSE,
    theme_setting VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    department VARCHAR(100),
    is_public BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(10),
    objective TEXT,
    priority_level INTEGER
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_user_id INTEGER REFERENCES users_system(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    progress_percentage INTEGER,
    tag_category VARCHAR(50),
    is_completed BOOLEAN DEFAULT FALSE,
    created_by_user_id INTEGER REFERENCES users_system(user_id),
    importance_index SMALLINT
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_name VARCHAR(50),
    join_date DATE,
    access_level INTEGER,
    can_edit BOOLEAN DEFAULT TRUE,
    is_lead BOOLEAN DEFAULT FALSE,
    notes TEXT
);
GRANT SELECT, INSERT, UPDATE ON users_system TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT ON users_system TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS recovery_email VARCHAR(255);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS address_line_one VARCHAR(255);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS city VARCHAR(100);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS zip_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS region VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS tax_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS attachment_path VARCHAR(512);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS environment VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS status_indicator VARCHAR(20);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS office_location VARCHAR(100);
INSERT INTO users_system (username, email, bio) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Migration Project', '2023-10-01', 50000.00);
INSERT INTO tasks (title, project_id, assigned_user_id) VALUES ('Initial Setup', 1, 1);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Lead');
UPDATE users_system SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET status = 'IN_PROGRESS' WHERE project_name = 'Migration Project';
UPDATE tasks SET progress_percentage = 10 WHERE title = 'Initial Setup';
UPDATE project_members SET access_level = 5 WHERE role_name = 'Lead';
INSERT INTO users_system (username, email) VALUES ('dev_one', 'dev1@example.com');
INSERT INTO users_system (username, email) VALUES ('dev_two', 'dev2@example.com');
INSERT INTO tasks (title, project_id) VALUES ('Database Refactor', 1);
INSERT INTO tasks (title, project_id) VALUES ('Index Optimization', 1);
INSERT INTO projects (project_name, start_date) VALUES ('Frontend Redesign', '2023-11-01');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 3, 'Designer');
UPDATE tasks SET importance_index = 10 WHERE title = 'Database Refactor';
UPDATE tasks SET importance_index = 8 WHERE title = 'Index Optimization';
UPDATE projects SET objective = 'Modernize the stack' WHERE project_name = 'Frontend Redesign';
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS avatar_url VARCHAR(512);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS linkedin_profile VARCHAR(512);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS github_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS lead_developer_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS test_coverage_pct INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS hourly_rate NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS vacation_days INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS emergency_contact_name VARCHAR(100);