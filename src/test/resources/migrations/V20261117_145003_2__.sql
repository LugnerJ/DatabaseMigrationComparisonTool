DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS read_only_role;

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE read_only_role;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(200) NOT NULL,
    due_date DATE,
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    status VARCHAR(50) DEFAULT 'open'
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(100)
);

GRANT SELECT ON users TO read_only_role;
GRANT SELECT ON projects TO read_only_role;
GRANT SELECT ON project_milestones TO read_only_role;
GRANT SELECT ON tasks TO read_only_role;
GRANT SELECT ON task_comments TO read_only_role;
GRANT SELECT ON project_assignments TO read_only_role;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT read_only_role TO app_user;

INSERT INTO users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO projects (owner_id, project_name, budget) VALUES (1, 'Alpha Migration', 50000.00);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Initialize Database', 1);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting the migration process');

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN deadline TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE project_milestones ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_milestones ADD COLUMN is_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;

INSERT INTO users (username, email, bio, department) VALUES ('dev_user', 'dev@example.com', 'Backend specialist', 'Engineering');
INSERT INTO projects (owner_id, project_name, budget, client_name, priority_level) VALUES (2, 'Beta Platform', 75000.00, 'Global Corp', 2);
INSERT INTO tasks (project_id, assigned_to, title, priority, deadline) VALUES (2, 2, 'Build API', 1, '2024-12-31 23:59:59+00');
INSERT INTO task_comments (task_id, user_id, comment_text, visibility_level) VALUES (2, 2, 'API architecture finalized', 1);

UPDATE projects SET status = 'active' WHERE project_id = 1;
UPDATE tasks SET status = 'in_progress' WHERE task_id = 1;

ALTER TABLE users RENAME COLUMN bio TO profile_summary;
ALTER TABLE projects RENAME COLUMN client_name TO client_org;

INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_milestones (project_id, milestone_name, due_date, description, completion_percentage) VALUES (1, 'Phase 1 Complete', '2024-06-01', 'Initial database schema and user management', 100);

ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;

DELETE FROM task_comments WHERE visibility_level = 0;

INSERT INTO users (username, email, department) VALUES ('guest', 'guest@example.com', 'Operations');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 3, 'Auditor');

CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON tasks(project_id);
CREATE INDEX idx_task_assigned ON tasks(assigned_to);
CREATE INDEX idx_comment_task ON task_comments(task_id);

ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;

-- End of migration script sequence --