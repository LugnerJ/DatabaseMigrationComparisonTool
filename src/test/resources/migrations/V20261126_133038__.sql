DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_viewer;

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'draft'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_app(user_id),
    role VARCHAR(100),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users_app(user_id),
    title VARCHAR(1000) NOT NULL,
    priority INT DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES users_app(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_app(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    level_access INT DEFAULT 0
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_viewer;

ALTER TABLE users_app ADD COLUMN IF NOT EXISTS phone_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_modified TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS estimated_hours INT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS comments_allowed BOOLEAN DEFAULT TRUE;

INSERT INTO users_app (username, email, bio) VALUES ('admin_user', 'admin@example.com', 'System administrator account');
INSERT INTO projects (project_name, description, status) VALUES ('Initial Migration', 'Project created via SQL script', 'active');
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'Refactor Database Schema', 10);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Starting the migration process now.');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead Developer');

INSERT INTO users_app (username, email, bio) VALUES ('dev_user', 'dev@example.com', 'Developer account');
INSERT INTO projects (project_name, description, status) VALUES ('Secondary Project', 'Secondary data setup', 'planning');
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (2, 2, 'Design API Endpoints', 20);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'API design document is ready for review.');
INSERT INTO project_assignments (project_id, user_id, level_access) VALUES (2, 2, 5);

INSERT INTO users_app (username, email, bio) VALUES ('qa_user', 'qa@example.com', 'Quality Assurance lead');
INSERT INTO projects (project_name, status) VALUES ('Maintenance', 'on-hold');
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (3, 'Testing phase', 40);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'Found several bugs.');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 3, 'QA Analyst');

INSERT INTO users_app (username, email, bio) VALUES ('guest_user', 'guest@example.com', 'Guest viewer');
INSERT INTO project_assignments (project_id, user_id, level_access) VALUES (1, 4, 1);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'Final documentation', 5);

INSERT INTO users_app (username, email) VALUES ('temp_user_1', 'temp1@example.com');
INSERT INTO users_app (username, email) VALUES ('temp_user_2', 'temp2@example.com');
INSERT INTO users_app (username, email) VALUES ('temp_user_3', 'temp3@example.com');
INSERT INTO users_app (username, email) VALUES ('temp_user_4', 'temp4@example.com');
INSERT INTO users_app (username, email) VALUES ('temp_user_5', 'temp5@example.com');

INSERT INTO projects (project_name, budget) VALUES ('Q1 Strategy', 50000);
INSERT INTO projects (project_name, budget) VALUES ('Q2 Strategy', 75000);
INSERT INTO projects (project_name, budget) VALUES ('Q3 Strategy', 100000);
INSERT INTO projects (project_name, budget) VALUES ('Q4 Strategy', 125000);

INSERT INTO tasks (project_id, title) VALUES (4, 'Market Analysis');
INSERT INTO tasks (project_id, title) VALUES (5, 'Competitor Benchmarking');
INSERT INTO tasks (project_id, title) VALUES (6, 'Product Roadmap');
INSERT INTO tasks (project_id, title) VALUES (7, 'Budget Review');

INSERT INTO task_comments (task_id, comment_text) VALUES (4, 'Need more data.');
INSERT INTO task_comments (task_id, comment_text) VALUES (5, 'Completed initial analysis.');
INSERT INTO task_comments (task_id, comment_text) VALUES (6, 'Roadmap approved.');
INSERT INTO task_comments (task_id, comment_text) VALUES (7, 'Budget looks tight.');

INSERT INTO project_members (project_id, role) VALUES (4, 'Manager');
INSERT INTO project_members (project_id, role) VALUES (5, 'Contributor');
INSERT INTO project_members (project_id, role) VALUES (6, 'Viewer');
INSERT INTO project_members (project_id, role) VALUES (7, 'Manager');

UPDATE projects SET status = 'completed' WHERE project_name LIKE 'Q%';
UPDATE tasks SET is_completed = TRUE WHERE estimated_hours < 10;
UPDATE users_app SET is_active = FALSE WHERE username LIKE 'temp%';

INSERT INTO projects (project_name, status) VALUES ('Legacy Cleanup', 'closed');
INSERT INTO tasks (project_id, title) VALUES (8, 'Archive logs');
INSERT INTO tasks (project_id, title) VALUES (8, 'Delete temporary files');
INSERT INTO task_comments (task_id, comment_text) VALUES (8, 'Cleanup in progress.');

ALTER TABLE users_app ALTER COLUMN bio SET DEFAULT 'No bio provided';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'draft';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE task_comments ALTER COLUMN is_edited SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN comments_allowed SET DEFAULT TRUE;

CREATE INDEX idx_user_name ON users_app(username);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_project ON tasks(project_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_assignment_user ON project_assignments(user_id)