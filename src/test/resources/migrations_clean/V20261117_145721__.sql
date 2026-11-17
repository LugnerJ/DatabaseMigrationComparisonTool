DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    full_name TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status TEXT DEFAULT 'planning'
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 0,
    estimated_hours NUMERIC(10, 2),
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    membership_role TEXT,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT ON users TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO developer_user;
GRANT SELECT ON projects TO developer_user;
INSERT INTO users (username, email, full_name, role_level) VALUES ('admin', 'admin@sys.local', 'System Admin', 10);
INSERT INTO users (username, email, full_name, role_level) VALUES ('dev1', 'dev1@sys.local', 'Developer One', 1);
INSERT INTO projects (project_name, budget, status) VALUES ('Alpha Project', 50000.00, 'active');
INSERT INTO projects (project_name, budget, status) VALUES ('Beta Project', 75000.00, 'in_progress');
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Setup DB', 'Initialize database schema', 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Write Tests', 'Implement unit tests', 2);
INSERT INTO tasks (project_id, title, description, priority) VALUES (2, 'Design API', 'Define endpoints', 1);
INSERT INTO task_assignments (task_id, user_id) VALUES (1, 2);
INSERT INTO task_assignments (task_id, user_id) VALUES (2, 2);
INSERT INTO task_assignments (task_id, user_id) VALUES (3, 2);
INSERT INTO project_members (project_id, user_id, membership_role) VALUES (1, 2, 'Lead');
INSERT INTO project_members (project_id, user_id, membership_role) VALUES (2, 2, 'Contributor');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN category TEXT;
ALTER TABLE tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN currency_code TEXT DEFAULT 'USD';
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN employee_code TEXT;
ALTER TABLE tasks ADD COLUMN audit_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_updated_by TEXT;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN preferred_language TEXT DEFAULT 'en';
ALTER TABLE users ADD COLUMN theme_preference TEXT DEFAULT 'light';
ALTER TABLE tasks ADD COLUMN complexity_rating INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE task_assignments ADD COLUMN status TEXT DEFAULT 'active';
ALTER TABLE task_assignments ADD COLUMN note TEXT;
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN middle_name TEXT;
ALTER TABLE users ADD COLUMN address_line1 TEXT;
ALTER TABLE users ADD COLUMN city TEXT;
ALTER TABLE users ADD COLUMN zip_code TEXT;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_level TEXT DEFAULT 'low';
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE task_assignments ADD COLUMN hours_spent NUMERIC(8, 2) DEFAULT 0;
ALTER TABLE task_assignments ADD COLUMN reported_date DATE;
ALTER TABLE project_members ADD COLUMN vacation_days INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN manager_id INTEGER;
ALTER TABLE users ADD COLUMN emergency_contact TEXT;
ALTER TABLE projects ADD COLUMN target_market TEXT;
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE task_assignments ADD COLUMN milestone_id INTEGER;
ALTER TABLE project_members ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN methodology TEXT;
ALTER TABLE tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE task_assignments ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN review_cycle_months INTEGER DEFAULT 6;