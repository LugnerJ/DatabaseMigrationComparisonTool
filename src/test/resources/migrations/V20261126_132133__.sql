DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    preferences TEXT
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
    priority INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255),
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    category VARCHAR(100),
    tags TEXT
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON users TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON project_members TO app_user_read;
GRANT SELECT ON project_tasks TO app_user_read;

GRANT SELECT, INSERT, UPDATE ON users TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user_write;

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_assignee ON project_tasks(assignee_id);
CREATE INDEX idx_members_project ON project_members(project_id);

INSERT INTO users (username, email, bio) VALUES ('admin', 'admin@example.com', 'System Administrator');
INSERT INTO projects (owner_id, title, status) VALUES (1, 'Initial Project', 'active');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Setup DB', 'Initialize migration scripts');

ALTER TABLE users ADD COLUMN last_ip VARCHAR(45);
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);

INSERT INTO users (username, email) VALUES ('user1', 'u1@test.com');
INSERT INTO users (username, email) VALUES ('user2', 'u2@test.com');
INSERT INTO users (username, email) VALUES ('user3', 'u3@test.com');
INSERT INTO users (username, email) VALUES ('user4', 'u4@test.com');
INSERT INTO users (username, email) VALUES ('user5', 'u5@test.com');
INSERT INTO users (username, email) VALUES ('user6', 'u6@test.com');
INSERT INTO users (username, email) VALUES ('user7', 'u7@test.com');
INSERT INTO users (username, email) VALUES ('user8', 'u8@test.com');
INSERT INTO users (username, email) VALUES ('user9', 'u9@test.com');
INSERT INTO users (username, email) VALUES ('user10', 'u10@test.com');

INSERT INTO project_tasks (project_id, title) VALUES (1, 'Task A');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Task B');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Task C');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Task D');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Task E');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Task F');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Task G');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Task H');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Task I');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Task J');

COMMENT ON TABLE users IS 'Main user repository';
COMMENT ON COLUMN users.username IS 'Unique identifier for login';
COMMENT ON TABLE projects IS 'List of all system projects';
COMMENT ON COLUMN projects.budget IS 'Project budget in USD';

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'QA');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 4, 'Designer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 5, 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 6, 'Architect');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 7, 'DevOps');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 8, 'Analyst');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 9, 'Writer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 10, 'Support');

ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE project_tasks ALTER COLUMN completed SET DEFAULT FALSE;
ALTER TABLE users ALTER COLUMN active SET DEFAULT TRUE;

SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;