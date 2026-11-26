DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS read_only_viewer;

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department TEXT,
    full_name TEXT,
    manager_id INT REFERENCES users(user_id)
);

CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL REFERENCES users(user_id),
    role_name TEXT NOT NULL,
    joined_date DATE DEFAULT CURRENT_DATE,
    access_level INT DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INT,
    status TEXT DEFAULT 'planned',
    manager_id INT REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title TEXT NOT NULL,
    description TEXT,
    assigned_to INT REFERENCES users(user_id),
    due_date TIMESTAMP,
    estimated_hours INT,
    actual_hours INT,
    status TEXT DEFAULT 'todo'
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    responsibility_scope TEXT
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_viewer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_manager;

INSERT INTO users (username, email, full_name, department) VALUES ('admin_user', 'admin@corp.local', 'System Admin', 'IT');
INSERT INTO users (username, email, full_name, department) VALUES ('dev_lead', 'lead@corp.local', 'Lead Developer', 'Engineering');

INSERT INTO projects (name, description, status, budget) VALUES ('Alpha', 'Core System Upgrade', 'active', 50000.00);
INSERT INTO projects (name, description, status, budget) VALUES ('Beta', 'Data Migration', 'planned', 25000.00);

INSERT INTO tasks (project_id, title, assigned_to, status) VALUES (1, 'Refactor Auth Module', 2, 'in-progress');
INSERT INTO tasks (project_id, title, assigned_to, status) VALUES (1, 'Setup CI/CD', 2, 'todo');

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Ensure security headers are applied');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Work started on modules');

INSERT INTO project_assignments (project_id, user_id, responsibility_scope) VALUES (1, 2, 'Lead Backend');
INSERT INTO team_members (user_id, role_name, access_level) VALUES (1, 'Admin', 9);
INSERT INTO team_members (user_id, role_name, access_level) VALUES (2, 'Lead', 5);

INSERT INTO users (username, email, full_name) VALUES ('temp1', 't1@corp.local', 'Temp One');
INSERT INTO users (username, email, full_name) VALUES ('temp2', 't2@corp.local', 'Temp Two');
INSERT INTO users (username, email, full_name) VALUES ('temp3', 't3@corp.local', 'Temp Three');
INSERT INTO users (username, email, full_name) VALUES ('temp4', 't4@corp.local', 'Temp Four');
INSERT INTO users (username, email, full_name) VALUES ('temp5', 't5@corp.local', 'Temp Five');
INSERT INTO users (username, email, full_name) VALUES ('temp6', 't6@corp.local', 'Temp Six');
INSERT INTO users (username, email, full_name) VALUES ('temp7', 't7@corp.local', 'Temp Seven');
INSERT INTO users (username, email, full_name) VALUES ('temp8', 't8@corp.local', 'Temp Eight');
INSERT INTO users (username, email, full_name) VALUES ('temp9', 't9@corp.local', 'Temp Nine');
INSERT INTO users (username, email, full_name) VALUES ('temp10', 't10@corp.local', 'Temp Ten');

INSERT INTO tasks (project_id, title, status) VALUES (2, 'DB Schema Design', 'planned');
INSERT INTO tasks (project_id, title, status) VALUES (2, 'Migration Scripting', 'planned');
INSERT INTO tasks (project_id, title, status) VALUES (2, 'Integrate APIs', 'planned');
INSERT INTO tasks (project_id, title, status) VALUES (2, 'Load Testing', 'planned');
INSERT INTO tasks (project_id, title, status) VALUES (2, 'Performance Tuning', 'planned');
INSERT INTO tasks (project_id, title, status) VALUES (2, 'Final Report', 'planned');
INSERT INTO tasks (project_id, title, status) VALUES (2, 'Stakeholder Demo', 'planned');
INSERT INTO tasks (project_id, title, status) VALUES (2, 'Cleanup', 'planned');

UPDATE users SET department = 'Research' WHERE user_id > 2;
UPDATE projects SET status = 'completed' WHERE project_id = 1;
UPDATE tasks SET status = 'completed' WHERE project_id = 1;

INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Waiting for resources');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 1, 'Priority set to high');
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 1, 'Review required');
INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 2, 'Pending external approval');
INSERT INTO task_comments (task_id, author_id, content) VALUES (6, 2, 'Documentation needed');

ALTER TABLE projects ADD COLUMN version_tag TEXT;
ALTER TABLE tasks ADD COLUMN difficulty_rating INT;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE team_members ADD COLUMN department_id INT;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE tasks ADD COLUMN category TEXT;
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE team_members ADD COLUMN phone_number TEXT;
ALTER TABLE project_assignments ADD COLUMN project_role TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE projects ADD COLUMN security_clearance INT DEFAULT 0;
ALTER TABLE tasks ADD COLUMN security_clearance INT DEFAULT 0;
ALTER TABLE users ADD COLUMN security_clearance INT DEFAULT 0;
ALTER TABLE team_members ADD COLUMN certification_level INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE task_comments ADD COLUMN visibility_level TEXT DEFAULT 'public';
ALTER TABLE projects ADD COLUMN region TEXT;
ALTER TABLE tasks ADD COLUMN region TEXT;
ALTER TABLE users ADD COLUMN timezone TEXT;
ALTER TABLE team_members ADD COLUMN language_pref TEXT;
ALTER TABLE project_assignments ADD COLUMN work_type TEXT;
ALTER TABLE task_comments ADD COLUMN edit_count INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN parent_project_id INT REFERENCES projects(project_id);
ALTER TABLE tasks ADD COLUMN parent_task_id INT REFERENCES tasks(task_id);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE team_members ADD COLUMN status TEXT;
ALTER TABLE project_assignments ADD COLUMN assignment_type TEXT;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;