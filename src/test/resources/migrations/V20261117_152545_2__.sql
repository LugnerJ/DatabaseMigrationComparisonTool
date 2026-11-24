DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_editor;
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio_text TEXT,
    date_of_birth DATE,
    department_code VARCHAR(10)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget_amount NUMERIC(15, 2),
    status_flag VARCHAR(20) DEFAULT 'planned'
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    priority_level INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES system_users(user_id),
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    comment_text TEXT NOT NULL,
    created_by INTEGER REFERENCES system_users(user_id),
    timestamp_val TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    role_name VARCHAR(50),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_editor;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user_editor;
GRANT SELECT, INSERT ON task_comments TO app_user_editor;
INSERT INTO system_users (username, email_address) VALUES ('admin_root', 'admin@internal.corp');
INSERT INTO projects (project_name, start_date, budget_amount) VALUES ('Infrastructure Migration', '2023-01-01', 50000.00);
INSERT INTO user_profiles (user_id, first_name, last_name, department_code) VALUES (1, 'Super', 'User', 'IT');
INSERT INTO project_tasks (project_id, task_title, priority_level) VALUES (1, 'Database Schema Design', 5);
INSERT INTO project_tasks (project_id, task_title, priority_level) VALUES (1, 'Migration Scripting', 4);
INSERT INTO project_tasks (project_id, task_title, priority_level) VALUES (1, 'Data Validation', 3);
INSERT INTO project_tasks (project_id, task_title, priority_level) VALUES (1, 'Final Deployment', 5);
INSERT INTO project_tasks (project_id, task_title, priority_level) VALUES (1, 'Cleanup Old Tables', 2);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Initial draft completed', 1);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (2, 'Started scripting process', 1);
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Project Lead');
ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE system_users ADD COLUMN auth_token VARCHAR(255);
ALTER TABLE system_users ADD COLUMN failed_attempts INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN description_text TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(5, 2);
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status_flag SET DEFAULT 'active';
ALTER TABLE project_tasks ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE task_comments ALTER COLUMN timestamp_val SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN joined_date SET DEFAULT CURRENT_TIMESTAMP;
INSERT INTO system_users (username, email_address) VALUES ('editor_user', 'editor@internal.corp');
INSERT INTO user_profiles (user_id, first_name, last_name, department_code) VALUES (2, 'Editor', 'User', 'DOC');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Documentation Specialist');
UPDATE projects SET status_flag = 'in-progress' WHERE project_id = 1;
UPDATE project_tasks SET estimated_hours = 40.00 WHERE project_id = 1;
UPDATE project_tasks SET description_text = 'Detailed documentation of the existing schema' WHERE task_id = 1;
UPDATE user_profiles SET bio_text = 'Senior Systems Architect' WHERE user_id = 1;
UPDATE system_users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_root';
DELETE FROM task_comments WHERE comment_id > 100;
DELETE FROM project_tasks WHERE task_id > 100;
COMMIT;