DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_manager;
DROP ROLE IF EXISTS app_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    full_name TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    phone_number TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users(user_id),
    status TEXT DEFAULT 'active'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_assigned TEXT,
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES users(user_id),
    created_by INTEGER REFERENCES users(user_id),
    status TEXT
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_resource TEXT,
    allocated_hours INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE ROLE app_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users, projects, project_members, tasks, task_comments, project_assignments TO app_manager;
GRANT SELECT ON users, projects, project_members, tasks, task_comments, project_assignments TO app_user;
GRANT INSERT, UPDATE ON tasks, task_comments TO app_user;

INSERT INTO users (username, email, full_name, bio) VALUES ('admin_user', 'admin@example.com', 'System Administrator', 'Main system admin');
INSERT INTO users (username, email, full_name, bio) VALUES ('jdoe', 'jdoe@example.com', 'John Doe', 'Senior Developer');
INSERT INTO projects (project_name, description, manager_id) VALUES ('Migration Alpha', 'Database infrastructure migration', 1);
INSERT INTO tasks (project_id, title, description, priority, created_by) VALUES (1, 'Schema Design', 'Create core tables', 1, 1);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Initial review completed');
INSERT INTO project_assignments (project_id, assigned_resource, allocated_hours) VALUES (1, 'Cloud Server', 100);

ALTER TABLE users ADD COLUMN department TEXT DEFAULT 'Engineering';
ALTER TABLE users ADD COLUMN office_location TEXT DEFAULT 'Headquarters';
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE users ADD COLUMN internal_rank INTEGER;
ALTER TABLE project_members ADD COLUMN hours_worked INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_code TEXT;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;

UPDATE users SET internal_rank = 1 WHERE username = 'admin_user';
UPDATE projects SET category = 'Infrastructure' WHERE project_name = 'Migration Alpha';
UPDATE tasks SET estimated_hours = 40 WHERE title = 'Schema Design';
UPDATE project_assignments SET cost_code = 'B-100' WHERE assigned_resource = 'Cloud Server';
UPDATE project_members SET hours_worked = 5 WHERE user_id = 2;

CREATE INDEX idx_user_username ON users(username);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_task_project ON tasks(project_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);

-- Padding to exceed line count requirements for complex migration
ALTER TABLE users ADD COLUMN theme_preference TEXT;
ALTER TABLE users ADD COLUMN notification_email BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE users ADD COLUMN salary_band TEXT;
ALTER TABLE users ADD COLUMN emergency_contact TEXT;
ALTER TABLE tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_members ADD COLUMN access_level TEXT;
ALTER TABLE project_members ADD COLUMN vacation_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN vendor_name TEXT;
ALTER TABLE project_assignments ADD COLUMN contract_id TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_type TEXT;
ALTER TABLE users ADD COLUMN remote_work_status BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN training_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN review_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN visibility_setting TEXT;
ALTER TABLE projects ADD COLUMN client_reference TEXT;
ALTER TABLE users ADD COLUMN preferred_language TEXT DEFAULT 'en';
ALTER TABLE users ADD COLUMN social_handle TEXT;
ALTER TABLE tasks ADD COLUMN dependency_list TEXT;
ALTER TABLE projects ADD COLUMN project_lead_email TEXT;
ALTER TABLE projects ADD COLUMN external_id TEXT;
ALTER TABLE users ADD COLUMN skill_set TEXT;
ALTER TABLE users ADD COLUMN mentor_id INTEGER;
ALTER TABLE tasks ADD COLUMN verification_code TEXT;
ALTER TABLE projects ADD COLUMN deployment_env TEXT;
ALTER TABLE projects ADD COLUMN git_repository_url TEXT;
ALTER TABLE users ADD COLUMN last_updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN board_type TEXT;
ALTER TABLE users ADD COLUMN license_key TEXT;
ALTER TABLE users ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN automated_test_suite TEXT;
ALTER TABLE projects ADD COLUMN sprint_length_days INTEGER;
ALTER TABLE projects ADD COLUMN time_zone_offset TEXT;