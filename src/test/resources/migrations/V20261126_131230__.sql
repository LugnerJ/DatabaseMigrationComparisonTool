DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS reporting_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    department_code VARCHAR(50),
    employee_grade INT,
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    manager_id INT REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INT,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INT REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    user_id INT REFERENCES users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role_description VARCHAR(255),
    allocated_hours FLOAT,
    assigned_date DATE
);

CREATE ROLE analyst_role;
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT analyst_role TO reporting_user;

INSERT INTO users (username, email, department_code, employee_grade) 
VALUES ('admin_user', 'admin@corp.com', 'IT', 10);

INSERT INTO projects (project_name, start_date, budget, status) 
VALUES ('Cloud Migration', '2023-01-01', 500000.00, 'IN_PROGRESS');

INSERT INTO tasks (project_id, title, priority, due_date) 
VALUES (1, 'Database Schema Design', 1, '2023-06-01 12:00:00+00');

INSERT INTO task_comments (task_id, user_id, content) 
VALUES (1, 1, 'Initial schema planning completed.');

INSERT INTO project_assignments (project_id, user_id, role_description, allocated_hours) 
VALUES (1, 1, 'Lead Architect', 40.0);

ALTER TABLE users ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_score INT;
ALTER TABLE tasks ADD COLUMN difficulty_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE task_comments ADD COLUMN edit_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE projects ADD COLUMN target_platform VARCHAR(100);
ALTER TABLE tasks ADD COLUMN sub_task_count INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN attachment_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN seniority_level VARCHAR(50);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM public;

INSERT INTO users (username, email, department_code) SELECT 'user_' || i, 'user_' || i || '@test.com', 'SALES' FROM generate_series(1, 20) AS i;
INSERT INTO projects (project_name, start_date, budget) SELECT 'Project_' || i, '2023-01-01', 1000 * i FROM generate_series(1, 10) AS i;
INSERT INTO tasks (project_id, title, priority) SELECT (i % 10) + 1, 'Subtask_' || i, i FROM generate_series(1, 50) AS i;
INSERT INTO task_comments (task_id, user_id, content) SELECT (i % 50) + 1, 1, 'Comment number ' || i FROM generate_series(1, 50) AS i;
INSERT INTO project_assignments (project_id, user_id, role_description) SELECT (i % 10) + 1, 1, 'Contributor' FROM generate_series(1, 30) AS i;

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 1;
UPDATE projects SET status = 'COMPLETED' WHERE budget < 2000;
UPDATE tasks SET difficulty_level = 'HARD' WHERE priority > 5;
UPDATE task_comments SET visibility_level = 'PUBLIC' WHERE char_length(content) > 10;
UPDATE project_assignments SET seniority_level = 'JUNIOR' WHERE allocated_hours IS NULL;

DELETE FROM task_comments WHERE created_at < '2020-01-01';
DELETE FROM projects WHERE status = 'ARCHIVED';
DELETE FROM users WHERE is_active = FALSE;

INSERT INTO users (username, email) VALUES ('temp_worker_1', 'temp1@org.com');
INSERT INTO users (username, email) VALUES ('temp_worker_2', 'temp2@org.com');
INSERT INTO users (username, email) VALUES ('temp_worker_3', 'temp3@org.com');
INSERT INTO users (username, email) VALUES ('temp_worker_4', 'temp4@org.com');
INSERT INTO users (username, email) VALUES ('temp_worker_5', 'temp5@org.com');

UPDATE projects SET priority_score = 100 WHERE project_id = 1;
UPDATE projects SET priority_score = 50 WHERE project_id = 2;
UPDATE projects SET priority_score = 10 WHERE project_id = 3;

ALTER TABLE users DROP COLUMN bio;
ALTER TABLE projects DROP COLUMN target_platform;
ALTER TABLE tasks DROP COLUMN estimated_hours;
ALTER TABLE task_comments DROP COLUMN attachment_url;
ALTER TABLE project_assignments DROP COLUMN cost_center_id;