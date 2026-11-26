DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_reporter;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    preferences_data TEXT,
    full_name TEXT,
    department_code VARCHAR(10)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    owner_id INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    metadata_info TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name TEXT,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    efficiency_score REAL
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    priority INTEGER,
    deadline TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES users(user_id),
    created_by INTEGER REFERENCES users(user_id),
    estimated_hours REAL,
    actual_hours REAL,
    state_code VARCHAR(10)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    revision_count INTEGER DEFAULT 0
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    member_id INTEGER REFERENCES project_members(member_id),
    allocation_percentage REAL,
    start_date DATE,
    end_date DATE,
    notes TEXT
);
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_manager;
GRANT SELECT ON users TO app_reporter;
GRANT SELECT ON projects TO app_reporter;
GRANT SELECT ON project_members TO app_reporter;
GRANT SELECT ON tasks TO app_reporter;
GRANT SELECT ON task_comments TO app_reporter;
GRANT SELECT ON project_assignments TO app_reporter;
INSERT INTO users (username, email, full_name, department_code) VALUES ('admin_user', 'admin@example.com', 'System Administrator', 'ADM');
INSERT INTO users (username, email, full_name, department_code) VALUES ('dev_one', 'dev1@example.com', 'Developer One', 'DEV');
INSERT INTO users (username, email, full_name, department_code) VALUES ('dev_two', 'dev2@example.com', 'Developer Two', 'DEV');
INSERT INTO projects (name, description, budget, status, owner_id) VALUES ('Core Migration', 'Database migration project', 50000.00, 'IN_PROGRESS', 1);
INSERT INTO project_members (project_id, user_id, role_name, is_lead) VALUES (1, 2, 'Lead Developer', TRUE);
INSERT INTO project_members (project_id, user_id, role_name, is_lead) VALUES (1, 3, 'Backend Developer', FALSE);
INSERT INTO tasks (project_id, title, priority, assigned_to, created_by, state_code) VALUES (1, 'Setup Schema', 1, 2, 1, 'OPEN');
INSERT INTO tasks (project_id, title, priority, assigned_to, created_by, state_code) VALUES (1, 'Implement Auth', 2, 3, 1, 'OPEN');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Initial schema design complete');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 3, 'Looks good, starting implementation');
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN version_tag TEXT;
ALTER TABLE tasks ADD COLUMN severity_level INTEGER;
ALTER TABLE project_members ADD COLUMN availability_rate REAL;
ALTER TABLE task_comments ADD COLUMN visibility_mode TEXT;
ALTER TABLE project_assignments ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN assignment_id SET DEFAULT nextval('project_assignments_assignment_id_seq');