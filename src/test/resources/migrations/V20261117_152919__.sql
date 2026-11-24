DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS app_user;

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    details TEXT,
    priority SMALLINT DEFAULT 0,
    status VARCHAR(50) DEFAULT 'todo',
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    author_id INTEGER NOT NULL REFERENCES users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    worker_id INTEGER NOT NULL REFERENCES users(user_id),
    hours_allocated INTEGER DEFAULT 0,
    is_completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON TABLE users TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO app_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO service_admin;

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN status_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE users ADD COLUMN last_updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN complexity_score INTEGER;

INSERT INTO users (username, email, role_level) VALUES ('admin_root', 'root@company.local', 99);
INSERT INTO projects (project_name, start_date, budget, manager_id) VALUES ('Alpha Project', CURRENT_DATE, 50000.00, 1);
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Initial Setup', 1, 'in-progress');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Starting the implementation phase now.');

CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_members_user ON project_members(user_id);
CREATE INDEX idx_members_project ON project_members(project_id);
CREATE INDEX idx_assignments_worker ON project_assignments(worker_id);
CREATE INDEX idx_assignments_task ON project_assignments(task_id);

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN content SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN worker_id SET NOT NULL;

INSERT INTO users (username, email, role_level) VALUES ('dev_user', 'dev@company.local', 1);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Database Refactoring', 2, 'todo');
INSERT INTO project_assignments (task_id, worker_id, hours_allocated) VALUES (2, 2, 40);

UPDATE projects SET status_code = 'active' WHERE project_id = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE project_id = 1;
UPDATE users SET last_updated_at = CURRENT_TIMESTAMP WHERE user_id = 1;
UPDATE task_comments SET is_pinned = TRUE WHERE comment_id = 1;

ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(100);

CREATE INDEX idx_tasks_created_by ON project_tasks(created_by_user_id);
CREATE INDEX idx_projects_dept ON projects(department_id);
CREATE INDEX idx_users_lang ON users(preferred_language);
CREATE INDEX idx_members_clearance ON project_members(security_clearance_level);
CREATE INDEX idx_assignments_phase ON project_assignments(phase_name);

INSERT INTO users (username, email, role_level) VALUES ('guest_viewer', 'guest@company.local', 0);
INSERT INTO projects (project_name, start_date, budget, manager_id) VALUES ('Beta Project', CURRENT_DATE, 10000.00, 1);
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (2, 'Design Phase', 1, 'todo');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Design docs uploaded.');

GRANT SELECT ON TABLE users TO PUBLIC;
GRANT SELECT ON TABLE projects TO PUBLIC;