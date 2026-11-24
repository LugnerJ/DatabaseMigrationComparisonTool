DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP ROLE IF EXISTS app_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1,
    last_login TIMESTAMP,
    bio TEXT,
    phone_number VARCHAR(50),
    preferred_language VARCHAR(10)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department VARCHAR(100),
    priority_score INTEGER,
    client_name VARCHAR(255),
    manager_id INTEGER REFERENCES users_app(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users_app(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    complexity_level VARCHAR(20),
    is_milestone BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_app(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_visible BOOLEAN DEFAULT TRUE,
    is_edited BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(1024),
    ip_address VARCHAR(45)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(255),
    is_lead BOOLEAN DEFAULT FALSE,
    allocation_percentage INTEGER,
    notes TEXT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users_app TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user;
INSERT INTO users_app (username, email, bio) VALUES ('admin_user', 'admin@corp.com', 'System Administrator');
INSERT INTO projects (name, description, budget, status) VALUES ('Migration Alpha', 'System database migration', 50000.00, 'in-progress');
INSERT INTO tasks (title, description, status) VALUES ('Prepare schema', 'Draft initial database schema', 'pending');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial migration step started');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Lead Developer');
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS timezone VARCHAR(100);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS notification_settings TEXT;
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS profile_color VARCHAR(10);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS login_count INTEGER DEFAULT 0;
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS internal_code VARCHAR(50);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS department_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_ref_code VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS public_url VARCHAR(1024);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS audit_trail_id INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS review_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS reviewer_id INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS parent_comment_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS end_date DATE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS currency_code VARCHAR(5);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS contract_id VARCHAR(50);
ALTER TABLE projects RENAME COLUMN manager_id TO project_lead_id;
ALTER TABLE users_app RENAME COLUMN preferred_language TO lang_code;
ALTER TABLE tasks RENAME COLUMN complexity_level TO task_difficulty;
ALTER TABLE task_comments RENAME COLUMN attachment_path TO file_reference;
ALTER TABLE project_assignments RENAME COLUMN allocation_percentage TO resource_allocation;
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planned';
ALTER TABLE users_app ALTER COLUMN role_level SET DEFAULT 1;
ALTER TABLE project_assignments ALTER COLUMN is_lead SET DEFAULT FALSE;
ALTER TABLE task_comments ALTER COLUMN is_visible SET DEFAULT TRUE;
ALTER TABLE users_app ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE tasks ALTER COLUMN actual_hours SET DEFAULT 0;
ALTER TABLE users_app ALTER COLUMN login_count SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN resource_allocation SET DEFAULT 100;
ALTER TABLE projects ALTER COLUMN archived SET DEFAULT FALSE;
ALTER TABLE tasks ALTER COLUMN review_needed SET DEFAULT FALSE;
ALTER TABLE task_comments ALTER COLUMN is_edited SET DEFAULT FALSE;