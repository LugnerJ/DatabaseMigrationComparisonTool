DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_admin;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'pending'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(250) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    department_code VARCHAR(10)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users_profiles(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_assigned VARCHAR(50),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    task_details TEXT,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0
);

GRANT SELECT, INSERT, UPDATE ON users_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON users_profiles TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;

INSERT INTO users_profiles (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO users_profiles (username, email) VALUES ('dev_user', 'dev@example.com');
INSERT INTO projects (name, budget, department_code) VALUES ('Core Migration', 50000.00, 'IT');
INSERT INTO project_members (user_id, project_id, role_assigned) VALUES (1, 1, 'Lead');
INSERT INTO project_tasks (project_id, title, task_details) VALUES (1, 'Setup DB', 'Initialize base schema');

ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS preferences_theme VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS language_code VARCHAR(5);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS region_code VARCHAR(5);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS security_clearance INTEGER;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS failed_attempts INTEGER DEFAULT 0;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS manager_id INTEGER REFERENCES users_profiles(user_id);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS status VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS audit_log_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_ref_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS resolution_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS created_by INTEGER REFERENCES users_profiles(user_id);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS severity_score INTEGER;

ALTER TABLE project_members ADD COLUMN IF NOT EXISTS hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_level INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS remote_worker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS vacation_start DATE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS vacation_end DATE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS last_review_date DATE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS performance_rating INTEGER;

INSERT INTO project_tasks (project_id, title, task_details) VALUES (1, 'Task 2', 'Implement logic');
INSERT INTO project_tasks (project_id, title, task_details) VALUES (1, 'Task 3', 'Review Code');
INSERT INTO project_tasks (project_id, title, task_details) VALUES (1, 'Task 4', 'Deploy Build');
INSERT INTO project_tasks (project_id, title, task_details) VALUES (1, 'Task 5', 'Test Suite');
INSERT INTO project_tasks (project_id, title, task_details) VALUES (1, 'Task 6', 'Documentation');
INSERT INTO project_tasks (project_id, title, task_details) VALUES (1, 'Task 7', 'Client Sync');
INSERT INTO project_tasks (project_id, title, task_details) VALUES (1, 'Task 8', 'Bug Fixes');
INSERT INTO project_tasks (project_id, title, task_details) VALUES (1, 'Task 9', 'Refactor');
INSERT INTO project_tasks (project_id, title, task_details) VALUES (1, 'Task 10', 'Final Release');