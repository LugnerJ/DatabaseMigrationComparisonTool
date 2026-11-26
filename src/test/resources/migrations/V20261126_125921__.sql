DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_member;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    department VARCHAR(50),
    role_level INTEGER DEFAULT 1,
    failed_attempts INTEGER DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20),
    created_by INTEGER REFERENCES users(user_id),
    priority_score INTEGER,
    tags TEXT[],
    is_template BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    assigned_role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    permission_level INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(20),
    assigned_to INTEGER REFERENCES users(user_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_rank INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(255)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    allocation_percentage INTEGER DEFAULT 100,
    start_date DATE,
    end_date DATE,
    active_status BOOLEAN DEFAULT TRUE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_member WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON users TO team_member;
GRANT SELECT, UPDATE ON tasks TO team_member;
GRANT SELECT, INSERT ON task_comments TO team_member;

INSERT INTO users (username, email, bio, department, role_level) VALUES ('admin', 'admin@corp.com', 'System Administrator', 'IT', 10);
INSERT INTO users (username, email, bio, department, role_level) VALUES ('pm_user', 'pm@corp.com', 'Project Lead', 'Management', 5);
INSERT INTO users (username, email, bio, department, role_level) VALUES ('dev_user', 'dev@corp.com', 'Developer', 'Engineering', 2);

INSERT INTO projects (name, description, start_date, budget, status, created_by) VALUES ('Migration Alpha', 'Database Migration Project', '2023-01-01', 50000.00, 'Active', 1);
INSERT INTO projects (name, description, start_date, budget, status, created_by) VALUES ('Beta Release', 'Feature Development', '2023-06-01', 75000.00, 'Planning', 1);
INSERT INTO projects (name, description, start_date, budget, status, created_by) VALUES ('Maintenance', 'Routine updates', '2023-02-01', 10000.00, 'Active', 2);

INSERT INTO tasks (project_id, title, description, status, assigned_to, complexity_rank) VALUES (1, 'Schema Design', 'Create tables', 'In Progress', 3, 5);
INSERT INTO tasks (project_id, title, description, status, assigned_to, complexity_rank) VALUES (1, 'Data Migration', 'Move legacy data', 'Pending', 3, 8);
INSERT INTO tasks (project_id, title, description, status, assigned_to, complexity_rank) VALUES (2, 'API Auth', 'Implement JWT', 'Planning', 2, 7);

INSERT INTO task_comments (task_id, user_id, content, is_internal) VALUES (1, 1, 'Looks good', FALSE);
INSERT INTO task_comments (task_id, user_id, content, is_internal) VALUES (1, 3, 'Working on it', FALSE);
INSERT INTO task_comments (task_id, user_id, content, is_internal) VALUES (2, 2, 'Ensure indexes exist', TRUE);

INSERT INTO project_assignments (project_id, user_id, allocation_percentage) VALUES (1, 3, 100);
INSERT INTO project_assignments (project_id, user_id, allocation_percentage) VALUES (2, 3, 50);

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_code INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN flag_color VARCHAR(20);
ALTER TABLE project_members ADD COLUMN access_key UUID DEFAULT gen_random_uuid();
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN language_preference VARCHAR(5);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN external_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN emoji_icon VARCHAR(5);
ALTER TABLE project_assignments ADD COLUMN override_budget NUMERIC(12, 2);
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN blocked_reason TEXT;
ALTER TABLE project_members ADD COLUMN custom_theme VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT TRUE