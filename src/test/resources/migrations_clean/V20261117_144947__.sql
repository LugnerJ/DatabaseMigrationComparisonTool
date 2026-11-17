DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_reader;

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'user',
    last_login TIMESTAMP,
    profile_data TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    manager_id INTEGER REFERENCES users_app(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users_app(user_id),
    due_date TIMESTAMP,
    status VARCHAR(50) DEFAULT 'open',
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_app(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    assigned_role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE users_app ADD COLUMN bio TEXT;
ALTER TABLE users_app ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN created_by INTEGER REFERENCES users_app(user_id);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_reader;

INSERT INTO users_app (username, email, role, bio) VALUES ('admin_user', 'admin@example.com', 'admin', 'System Administrator');
INSERT INTO users_app (username, email, role, bio) VALUES ('dev_user', 'dev@example.com', 'user', 'Developer');
INSERT INTO projects (project_name, description, budget) VALUES ('Database Migration', 'Migrating legacy to PG 16', 50000.00);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Write Migration SQL', 'in-progress', 40);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial migration setup completed.');
INSERT INTO project_assignments (project_id, user_id, assigned_role) VALUES (1, 2, 'Lead Developer');

ALTER TABLE users_app ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;

INSERT INTO users_app (username, email) VALUES ('temp_user_1', 'temp1@example.com');
INSERT INTO users_app (username, email) VALUES ('temp_user_2', 'temp2@example.com');
INSERT INTO users_app (username, email) VALUES ('temp_user_3', 'temp3@example.com');
INSERT INTO users_app (username, email) VALUES ('temp_user_4', 'temp4@example.com');
INSERT INTO users_app (username, email) VALUES ('temp_user_5', 'temp5@example.com');
INSERT INTO projects (project_name, budget) VALUES ('Task X', 1000);
INSERT INTO projects (project_name, budget) VALUES ('Task Y', 2000);
INSERT INTO projects (project_name, budget) VALUES ('Task Z', 3000);
INSERT INTO projects (project_name, budget) VALUES ('Task A', 4000);
INSERT INTO projects (project_name, budget) VALUES ('Task B', 5000);
INSERT INTO tasks (title, status) VALUES ('Subtask 1', 'pending');
INSERT INTO tasks (title, status) VALUES ('Subtask 2', 'pending');
INSERT INTO tasks (title, status) VALUES ('Subtask 3', 'pending');
INSERT INTO tasks (title, status) VALUES ('Subtask 4', 'pending');
INSERT INTO tasks (title, status) VALUES ('Subtask 5', 'pending');
INSERT INTO task_comments (comment_text) VALUES ('Comment 1');
INSERT INTO task_comments (comment_text) VALUES ('Comment 2');
INSERT INTO task_comments (comment_text) VALUES ('Comment 3');
INSERT INTO task_comments (comment_text) VALUES ('Comment 4');
INSERT INTO task_comments (comment_text) VALUES ('Comment 5');
INSERT INTO project_assignments (assigned_role) VALUES ('Role 1');
INSERT INTO project_assignments (assigned_role) VALUES ('Role 2');
INSERT INTO project_assignments (assigned_role) VALUES ('Role 3');
INSERT INTO project_assignments (assigned_role) VALUES ('Role 4');
INSERT INTO project_assignments (assigned_role) VALUES ('Role 5');

ALTER TABLE users_app RENAME COLUMN bio TO user_biography;
ALTER TABLE projects RENAME COLUMN description TO project_summary;
ALTER TABLE tasks RENAME COLUMN status TO current_state;
ALTER TABLE task_comments RENAME COLUMN comment_text TO body;
ALTER TABLE project_assignments RENAME COLUMN assigned_role TO job_title;

ALTER TABLE users_app ALTER COLUMN user_biography SET DEFAULT 'No bio provided';
ALTER TABLE projects ALTER COLUMN project_summary SET DEFAULT 'No summary';
ALTER TABLE tasks ALTER COLUMN current_state SET DEFAULT 'open';
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

UPDATE users_app SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET is_completed = TRUE WHERE budget < 1000;
UPDATE tasks SET priority = 2 WHERE current_state = 'pending';
UPDATE task_comments SET created_at = CURRENT_TIMESTAMP WHERE comment_id > 0;
UPDATE project_assignments SET assigned_at = CURRENT_TIMESTAMP WHERE assignment_id > 0;

ALTER TABLE users_app SET (fillfactor = 90);
ALTER TABLE projects SET (fillfactor = 90);
ALTER TABLE tasks SET (fillfactor = 90);
ALTER TABLE task_comments SET (fillfactor = 90);
ALTER TABLE project_assignments SET (fillfactor = 90)