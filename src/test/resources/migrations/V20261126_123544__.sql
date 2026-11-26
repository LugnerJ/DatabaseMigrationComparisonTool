DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_member;

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT,
    department_code VARCHAR(10)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(250) NOT NULL,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    task_status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users_profiles(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_description VARCHAR(100),
    assigned_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_member WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON users_profiles TO project_manager;
GRANT SELECT, INSERT ON task_comments TO team_member;
GRANT SELECT ON tasks TO team_member;

ALTER TABLE users_profiles ADD COLUMN internal_id UUID DEFAULT gen_random_uuid();
ALTER TABLE projects ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN severity_rating INTEGER DEFAULT 1;

INSERT INTO users_profiles (username, email, bio) VALUES ('admin_user', 'admin@corp.com', 'System Administrator');
INSERT INTO users_profiles (username, email, bio) VALUES ('dev_user', 'dev@corp.com', 'Lead Developer');

INSERT INTO projects (project_name, budget, start_date, status, priority_level) VALUES ('Alpha Project', 50000.00, '2023-01-01', 'In Progress', 1);
INSERT INTO projects (project_name, budget, start_date, status, priority_level) VALUES ('Beta Project', 75000.00, '2023-02-01', 'Planning', 2);

INSERT INTO tasks (project_id, task_title, assigned_to, task_status) VALUES (1, 'Setup DB Schema', 2, 'Completed');
INSERT INTO tasks (project_id, task_title, assigned_to, task_status) VALUES (1, 'Refactor Auth', 2, 'Pending');

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Initial migration completed.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Starting work on refactoring.');

CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_assignee ON tasks(assigned_to);
CREATE INDEX idx_task_project ON tasks(project_id);

ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(150);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN importance_flag INTEGER DEFAULT 0;

INSERT INTO project_assignments (project_id, user_id, role_description, assigned_date) VALUES (1, 2, 'Lead Dev', CURRENT_DATE);

UPDATE projects SET client_name = 'Alpha Corp' WHERE project_name = 'Alpha Project';
UPDATE projects SET client_name = 'Beta Solutions' WHERE project_name = 'Beta Project';

GRANT USAGE ON SCHEMA public TO project_manager;
GRANT USAGE ON SCHEMA public TO team_member;

ALTER TABLE users_profiles RENAME COLUMN bio TO profile_description;
ALTER TABLE tasks RENAME COLUMN task_title TO title;
ALTER TABLE projects RENAME COLUMN priority_level TO urgency_rank;

-- Final cleanup of column metadata descriptions
COMMENT ON TABLE users_profiles IS 'Storage for system user details';
COMMENT ON TABLE projects IS 'Active projects within the organization';
COMMENT ON TABLE tasks IS 'Work items associated with specific projects';
COMMENT ON COLUMN projects.budget IS 'The allocated budget in USD';
COMMENT ON COLUMN tasks.due_date IS 'Deadline for completion';
COMMENT ON COLUMN task_comments.comment_text IS 'Body of the message';