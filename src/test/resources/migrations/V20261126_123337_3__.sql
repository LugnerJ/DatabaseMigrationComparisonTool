DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    full_name TEXT,
    bio TEXT,
    birth_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'active'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role TEXT,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    title TEXT NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    assigned_to INTEGER,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (task_id) REFERENCES tasks(task_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_id INTEGER NOT NULL,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (task_id) REFERENCES tasks(task_id)
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE users TO app_admin;
GRANT ALL PRIVILEGES ON TABLE profiles TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_members TO app_admin;
GRANT ALL PRIVILEGES ON TABLE tasks TO app_admin;
GRANT ALL PRIVILEGES ON TABLE task_comments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE users TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE profiles TO app_user;
GRANT SELECT ON TABLE projects TO app_user;
GRANT SELECT ON TABLE project_members TO app_user;
GRANT SELECT, INSERT ON TABLE tasks TO app_user;
GRANT SELECT, INSERT ON TABLE task_comments TO app_user;

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO users (username, email) VALUES ('standard_user', 'user@example.com');
INSERT INTO profiles (user_id, full_name) SELECT user_id, 'Admin User' FROM users WHERE username = 'admin_user';
INSERT INTO projects (name, description, budget) VALUES ('Migration Alpha', 'Database Migration Project', 50000.00);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Initialize DB', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Configure Roles', 2);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Started the task');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');

ALTER TABLE projects ADD COLUMN version_tag TEXT;
ALTER TABLE projects ADD COLUMN internal_code TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN last_updated_by INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE profiles ADD COLUMN phone_number TEXT;
ALTER TABLE project_assignments ADD COLUMN phase TEXT;
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_members_user ON project_members(user_id);

INSERT INTO users (username, email) VALUES ('dev1', 'dev1@example.com');
INSERT INTO users (username, email) VALUES ('dev2', 'dev2@example.com');
INSERT INTO users (username, email) VALUES ('tester1', 'tester1@example.com');
INSERT INTO users (username, email) VALUES ('manager1', 'manager1@example.com');
INSERT INTO users (username, email) VALUES ('guest1', 'guest1@example.com');
INSERT INTO projects (name, budget) VALUES ('Beta Project', 10000.00);
INSERT INTO projects (name, budget) VALUES ('Gamma Project', 20000.00);
INSERT INTO tasks (project_id, title) VALUES (2, 'Design Phase');
INSERT INTO tasks (project_id, title) VALUES (2, 'Drafting');
INSERT INTO tasks (project_id, title) VALUES (3, 'Testing');
INSERT INTO tasks (project_id, title) VALUES (3, 'Refactoring');
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 2, 'Work in progress');
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 3, 'Found a bug');
INSERT INTO project_assignments (project_id, task_id) VALUES (2, 2);
INSERT INTO project_assignments (project_id, task_id) VALUES (3, 3);
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Dev');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 3, 'QA');

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE projects ALTER COLUMN name SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN content SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 0;
ALTER TABLE users ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE task_comments ALTER COLUMN edited SET DEFAULT FALSE;
ALTER TABLE profiles ALTER COLUMN profile_id SET DEFAULT nextval('profiles_profile_id_seq');
ALTER TABLE users ALTER COLUMN user_id SET DEFAULT nextval('users_user_id_seq');
ALTER TABLE tasks ALTER COLUMN task_id SET DEFAULT nextval('tasks_task_id_seq');
ALTER TABLE projects ALTER COLUMN project_id SET DEFAULT nextval('projects_project_id_seq');
ALTER TABLE project_members ALTER COLUMN member_id SET DEFAULT nextval('project_members_member_id_seq');
ALTER TABLE project_assignments ALTER COLUMN assignment_id SET DEFAULT nextval('project_assignments_assignment_id_seq');
ALTER TABLE task_comments ALTER COLUMN comment_id SET DEFAULT nextval('task_comments_comment_id_seq')