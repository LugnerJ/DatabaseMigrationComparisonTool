DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    department VARCHAR(100),
    role_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    created_by INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    priority INTEGER,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    access_granted TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_write;

INSERT INTO users (username, email, department, role_level) VALUES ('admin_user', 'admin@corp.com', 'IT', 10);
INSERT INTO projects (project_name, start_date, budget, status, created_by) VALUES ('Alpha Migration', CURRENT_DATE, 50000.00, 'IN_PROGRESS', 1);
INSERT INTO tasks (project_id, task_title, priority, estimated_hours) VALUES (1, 'Database Refactoring', 1, 40.00);

INSERT INTO users (username, email, department) SELECT 'bot_' || i, 'bot' || i || '@test.com', 'automation' FROM generate_series(1, 10) AS i;
INSERT INTO projects (project_name, start_date, budget, status) SELECT 'Sub-Project ' || i, CURRENT_DATE, i * 1000, 'PLANNED' FROM generate_series(1, 5) AS i;
INSERT INTO tasks (project_id, task_title, priority, estimated_hours) SELECT (i % 5) + 1, 'Sub-Task ' || i, 2, 5.5 FROM generate_series(1, 20) AS i;
INSERT INTO task_comments (task_id, author_id, comment_text) SELECT (i % 20) + 1, (i % 10) + 2, 'Comment iteration ' || i FROM generate_series(1, 50) AS i;

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE projects ADD COLUMN metadata_info TEXT;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;

UPDATE users SET bio = 'Administrator' WHERE username = 'admin_user';
UPDATE projects SET version_tag = 'v1.0.0' WHERE project_id = 1;

INSERT INTO project_members (project_id, user_id, role_description) SELECT (i % 5) + 1, (i % 10) + 2, 'Developer' FROM generate_series(1, 15) AS i;

CREATE OR REPLACE FUNCTION get_user_activity(target_user_id INTEGER) RETURNS INTEGER AS $$
DECLARE
    total_tasks INTEGER;
BEGIN
    SELECT COUNT(*) INTO total_tasks FROM tasks WHERE assigned_to = target_user_id;
    RETURN total_tasks;
END;
$$ LANGUAGE plpgsql;

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Maintenance check 1');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Maintenance check 2');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Maintenance check 3');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Maintenance check 4');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Maintenance check 5');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Maintenance check 6');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Maintenance check 7');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Maintenance check 8');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Maintenance check 9');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Maintenance check 10');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Maintenance check 11');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Maintenance check 12');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Maintenance check 13');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Maintenance check 14');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Maintenance check 15');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Maintenance check 16');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Maintenance check 17');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Maintenance check 18');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Maintenance check 19');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Maintenance check 20');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Maintenance check 21');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Maintenance check 22');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Maintenance check 23');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Maintenance check 24');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Maintenance check 25');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Maintenance check 26');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Maintenance check 27');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Maintenance check 28');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Maintenance check 29');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Maintenance check 30')