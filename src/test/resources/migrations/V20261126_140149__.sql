DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS teams;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE teams (
    team_id SERIAL PRIMARY KEY,
    team_name VARCHAR(100) NOT NULL,
    department VARCHAR(100),
    established_date DATE
);

CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    team_id INTEGER REFERENCES teams(team_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE teams TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE team_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO project_manager_user;

GRANT SELECT ON TABLE users TO auditor_user;
GRANT SELECT ON TABLE teams TO auditor_user;
GRANT SELECT ON TABLE team_members TO auditor_user;
GRANT SELECT ON TABLE projects TO auditor_user;
GRANT SELECT ON TABLE tasks TO auditor_user;
GRANT SELECT ON TABLE task_comments TO auditor_user;
GRANT SELECT ON TABLE project_assignments TO auditor_user;

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_title SET NOT NULL;

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO teams (team_name, department) VALUES ('Alpha Team', 'Engineering');
INSERT INTO projects (project_name, budget) VALUES ('Migration Alpha', 50000.00);

INSERT INTO tasks (project_id, task_title, description) VALUES (1, 'Initial Setup', 'Initialize database schema');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Starting the migration process');

INSERT INTO team_members (team_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 1);

INSERT INTO users (username, email) VALUES ('user_2', 'u2@example.com');
INSERT INTO users (username, email) VALUES ('user_3', 'u3@example.com');
INSERT INTO users (username, email) VALUES ('user_4', 'u4@example.com');
INSERT INTO users (username, email) VALUES ('user_5', 'u5@example.com');
INSERT INTO users (username, email) VALUES ('user_6', 'u6@example.com');
INSERT INTO users (username, email) VALUES ('user_7', 'u7@example.com');
INSERT INTO users (username, email) VALUES ('user_8', 'u8@example.com');
INSERT INTO users (username, email) VALUES ('user_9', 'u9@example.com');
INSERT INTO users (username, email) VALUES ('user_10', 'u10@example.com');

INSERT INTO teams (team_name, department) VALUES ('Beta Team', 'Marketing');
INSERT INTO teams (team_name, department) VALUES ('Gamma Team', 'Sales');

INSERT INTO projects (project_name, budget) VALUES ('Beta Project', 10000.00);
INSERT INTO projects (project_name, budget) VALUES ('Gamma Project', 20000.00);

INSERT INTO tasks (project_id, task_title) VALUES (1, 'Task 2');
INSERT INTO tasks (project_id, task_title) VALUES (1, 'Task 3');
INSERT INTO tasks (project_id, task_title) VALUES (2, 'Task 4');

INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 2, 'Comment 1');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 3, 'Comment 2');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 2, 'Comment 3');

INSERT INTO project_assignments (project_id, user_id) VALUES (2, 2);
INSERT INTO project_assignments (project_id, user_id) VALUES (2, 3);
INSERT INTO project_assignments (project_id, user_id) VALUES (3, 4);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE tasks ADD COLUMN priority VARCHAR(20) DEFAULT 'medium';