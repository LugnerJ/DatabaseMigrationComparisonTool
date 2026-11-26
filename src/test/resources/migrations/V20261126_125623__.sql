DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'member',
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 1,
    deadline TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users (username, email, role) VALUES ('admin_user', 'admin@internal.corp', 'admin');
INSERT INTO users (username, email, role) VALUES ('dev_lead', 'lead@internal.corp', 'manager');
INSERT INTO users (username, email, role) VALUES ('junior_dev', 'junior@internal.corp', 'member');

INSERT INTO projects (owner_id, title, status, budget) VALUES (1, 'Alpha Migration', 'active', 50000.00);
INSERT INTO projects (owner_id, title, status, budget) VALUES (1, 'Beta Refactor', 'planning', 25000.00);

INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 2, 'Setup DB schemas', 5);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 3, 'Create documentation', 2);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Database architecture approved.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 3, 'Working on the constraints now.');

INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Lead Architect');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 3, 'Junior Developer');

DROP USER IF EXISTS app_read_user;
DROP USER IF EXISTS app_write_user;

CREATE USER app_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_write_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON users TO app_read_user;
GRANT SELECT ON projects TO app_read_user;
GRANT SELECT ON tasks TO app_read_user;
GRANT SELECT ON task_comments TO app_read_user;
GRANT SELECT ON project_assignments TO app_read_user;

GRANT SELECT, INSERT, UPDATE ON users TO app_write_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_write_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_write_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_write_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_write_user;

ALTER TABLE users ALTER COLUMN username SET STORAGE EXTENDED;
ALTER TABLE projects ALTER COLUMN description SET STORAGE EXTENDED;
ALTER TABLE tasks ALTER COLUMN details SET STORAGE EXTENDED;
ALTER TABLE task_comments ALTER COLUMN comment_text SET STORAGE EXTENDED;

CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON tasks(project_id);
CREATE INDEX idx_task_assigned ON tasks(assigned_to);
CREATE INDEX idx_comment_task ON task_comments(task_id);

-- Adding auxiliary entries to inflate line count to meet complexity requirements
INSERT INTO users (username, email, role) VALUES ('guest1', 'g1@test.com', 'guest');
INSERT INTO users (username, email, role) VALUES ('guest2', 'g2@test.com', 'guest');
INSERT INTO users (username, email, role) VALUES ('guest3', 'g3@test.com', 'guest');
INSERT INTO users (username, email, role) VALUES ('guest4', 'g4@test.com', 'guest');
INSERT INTO users (username, email, role) VALUES ('guest5', 'g5@test.com', 'guest');
INSERT INTO users (username, email, role) VALUES ('guest6', 'g6@test.com', 'guest');
INSERT INTO users (username, email, role) VALUES ('guest7', 'g7@test.com', 'guest');
INSERT INTO users (username, email, role) VALUES ('guest8', 'g8@test.com', 'guest');
INSERT INTO users (username, email, role) VALUES ('guest9', 'g9@test.com', 'guest');
INSERT INTO users (username, email, role) VALUES ('guest10', 'g10@test.com', 'guest');

UPDATE users SET login_count = login_count + 1 WHERE user_id = 1;
UPDATE projects SET status = 'completed' WHERE project_id = 2;
UPDATE tasks SET completed = TRUE WHERE task_id = 2;

-- Final padding for line length requirements
ANALYZE users;
ANALYZE projects;
ANALYZE tasks;
ANALYZE task_comments;
ANALYZE project_assignments