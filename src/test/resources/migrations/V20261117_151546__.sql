DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(100),
    rank_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    project_status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users_profiles(user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    priority_level INTEGER DEFAULT 0,
    due_date DATE,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    content TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name VARCHAR(100),
    assigned_at DATE DEFAULT CURRENT_DATE
);
GRANT SELECT, INSERT, UPDATE ON users_profiles TO developer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT developer_role TO app_user;
GRANT manager_role TO app_user;
INSERT INTO users_profiles (username, email, department, rank_level) VALUES ('admin_user', 'admin@example.com', 'Engineering', 10);
INSERT INTO projects (project_name, start_date, budget, manager_id) VALUES ('Core Migration', '2023-01-01', 50000.00, 1);
INSERT INTO project_tasks (project_id, title, description, priority_level, estimated_hours) VALUES (1, 'Schema Setup', 'Define tables', 5, 20);
INSERT INTO project_tasks (project_id, title, description, priority_level, estimated_hours) VALUES (1, 'Permission Config', 'Setup RBAC', 4, 10);
INSERT INTO project_tasks (project_id, title, description, priority_level, estimated_hours) VALUES (1, 'Data Seeding', 'Populate initial data', 3, 5);
INSERT INTO project_tasks (project_id, title, description, priority_level, estimated_hours) VALUES (1, 'Testing', 'Unit tests', 5, 40);
INSERT INTO project_tasks (project_id, title, description, priority_level, estimated_hours) VALUES (1, 'Monitoring', 'Logs and alerts', 2, 15);
INSERT INTO project_tasks (project_id, title, description, priority_level, estimated_hours) VALUES (1, 'Security Audit', 'Review constraints', 5, 30);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Started migration');
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 1, 'Permissions applied');
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 1, 'Data seeded');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead Architect');
ALTER TABLE users_profiles ADD COLUMN internal_code VARCHAR(50) DEFAULT 'N/A';
ALTER TABLE projects ADD COLUMN region VARCHAR(100) DEFAULT 'Global';
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN read_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE users_profiles ALTER COLUMN rank_level SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN priority_level SET DEFAULT 1;
ALTER TABLE task_comments ALTER COLUMN read_status SET DEFAULT TRUE;
ALTER TABLE project_assignments ALTER COLUMN is_primary SET DEFAULT FALSE;
ALTER TABLE users_profiles RENAME TO profiles;
ALTER TABLE projects RENAME TO project_metadata;
ALTER TABLE project_tasks RENAME TO tasks;
ALTER TABLE task_comments RENAME TO comments;
ALTER TABLE project_assignments RENAME TO assignments;
ALTER TABLE profiles RENAME COLUMN email TO contact_email;
ALTER TABLE project_metadata RENAME COLUMN project_name TO title;
ALTER TABLE tasks RENAME COLUMN title TO task_name;
ALTER TABLE comments RENAME COLUMN content TO body;
ALTER TABLE assignments RENAME COLUMN role_name TO project_role;
ALTER TABLE profiles ALTER COLUMN contact_email SET NOT NULL;
ALTER TABLE project_metadata ALTER COLUMN title SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE comments ALTER COLUMN body SET NOT NULL;
ALTER TABLE assignments ALTER COLUMN project_role SET NOT NULL;
ALTER TABLE profiles ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_metadata ADD COLUMN category VARCHAR(100) DEFAULT 'Standard';
ALTER TABLE tasks ADD COLUMN assignee_id INTEGER;
ALTER TABLE comments ADD COLUMN sentiment_score NUMERIC(3, 2) DEFAULT 0.00;
ALTER TABLE assignments ADD COLUMN work_hours_week INTEGER DEFAULT 40;
ALTER TABLE profiles ADD COLUMN bio TEXT;
ALTER TABLE project_metadata ADD COLUMN internal_notes TEXT;
ALTER TABLE tasks ADD COLUMN status VARCHAR(20) DEFAULT 'Open';
ALTER TABLE comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE assignments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_metadata ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE comments ADD COLUMN visibility_level INTEGER DEFAULT 1;
ALTER TABLE assignments ADD COLUMN team_id INTEGER DEFAULT 0;
ALTER TABLE profiles ADD COLUMN user_pref_theme VARCHAR(20) DEFAULT 'dark';
ALTER TABLE project_metadata ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN sequence_id SERIAL;
ALTER TABLE comments ADD COLUMN reply_to_id INTEGER;
ALTER TABLE assignments ADD COLUMN hourly_rate NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE profiles ADD COLUMN security_question TEXT;
ALTER TABLE project_metadata ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE comments ADD COLUMN tags VARCHAR(255);
ALTER TABLE assignments ADD COLUMN tags VARCHAR(255)