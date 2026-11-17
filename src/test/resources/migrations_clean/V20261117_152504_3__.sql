DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    profile_picture_url VARCHAR(500)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100) DEFAULT 'contributor',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    permissions_level INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'open',
    estimated_hours INTEGER,
    actual_hours INTEGER,
    tags VARCHAR(255)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_body TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_flagged BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_primary BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON users TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;

INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO users (username, email, bio) VALUES ('standard_user', 'user@example.com', 'Regular User');

INSERT INTO projects (owner_id, project_name, description, status, priority_level) 
VALUES (1, 'Alpha Project', 'Initial development phase', 'active', 5);

INSERT INTO project_tasks (project_id, assigned_to, task_title, status) 
VALUES (1, 2, 'Setup environment', 'in_progress');

INSERT INTO task_comments (task_id, user_id, comment_body) 
VALUES (1, 2, 'I have started the environment setup.');

INSERT INTO project_members (project_id, user_id, role) 
VALUES (1, 2, 'Developer');

INSERT INTO project_assignments (project_id, user_id, is_primary) 
VALUES (1, 2, TRUE);

-- Additional dummy data to expand line count
INSERT INTO users (username, email) VALUES ('user_3', 'u3@ex.com');
INSERT INTO users (username, email) VALUES ('user_4', 'u4@ex.com');
INSERT INTO users (username, email) VALUES ('user_5', 'u5@ex.com');
INSERT INTO users (username, email) VALUES ('user_6', 'u6@ex.com');
INSERT INTO users (username, email) VALUES ('user_7', 'u7@ex.com');
INSERT INTO users (username, email) VALUES ('user_8', 'u8@ex.com');
INSERT INTO users (username, email) VALUES ('user_9', 'u9@ex.com');
INSERT INTO users (username, email) VALUES ('user_10', 'u10@ex.com');

INSERT INTO projects (owner_id, project_name) VALUES (1, 'Project B');
INSERT INTO projects (owner_id, project_name) VALUES (1, 'Project C');
INSERT INTO projects (owner_id, project_name) VALUES (1, 'Project D');
INSERT INTO projects (owner_id, project_name) VALUES (1, 'Project E');
INSERT INTO projects (owner_id, project_name) VALUES (1, 'Project F');

INSERT INTO project_tasks (project_id, task_title) VALUES (2, 'Task B1');
INSERT INTO project_tasks (project_id, task_title) VALUES (2, 'Task B2');
INSERT INTO project_tasks (project_id, task_title) VALUES (3, 'Task C1');
INSERT INTO project_tasks (project_id, task_title) VALUES (3, 'Task C2');
INSERT INTO project_tasks (project_id, task_title) VALUES (4, 'Task D1');
INSERT INTO project_tasks (project_id, task_title) VALUES (5, 'Task E1');
INSERT INTO project_tasks (project_id, task_title) VALUES (6, 'Task F1');

INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 3, 'Comment 1');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 4, 'Comment 2');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (3, 5, 'Comment 3');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (3, 6, 'Comment 4');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (4, 7, 'Comment 5');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (5, 8, 'Comment 6');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (6, 9, 'Comment 7');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (7, 10, 'Comment 8');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN severity_score INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN last_contribution_date TIMESTAMP WITH TIME ZONE;