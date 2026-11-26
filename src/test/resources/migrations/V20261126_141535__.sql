DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS viewer_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER viewer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    bio TEXT,
    phone_number VARCHAR(20)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    head_of_dept_id INT REFERENCES users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    dept_id INT REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INT REFERENCES users(user_id),
    due_date TIMESTAMP,
    progress INT DEFAULT 0,
    is_critical BOOLEAN DEFAULT FALSE,
    notes TEXT
);

INSERT INTO users (username, email, bio) VALUES ('admin', 'admin@example.com', 'System Administrator');
INSERT INTO users (username, email, bio) VALUES ('jdoe', 'jdoe@example.com', 'Senior Developer');
INSERT INTO users (username, email, bio) VALUES ('asmith', 'asmith@example.com', 'Designer');

INSERT INTO departments (dept_name, location) VALUES ('Engineering', 'Building A');
INSERT INTO departments (dept_name, location) VALUES ('Design', 'Building B');

INSERT INTO projects (title, dept_id, status, priority) VALUES ('Cloud Migration', 1, 'in-progress', 1);
INSERT INTO projects (title, dept_id, status, priority) VALUES ('UI Overhaul', 2, 'planned', 2);

INSERT INTO project_tasks (project_id, task_name, progress) VALUES (1, 'Database Schema Setup', 100);
INSERT INTO project_tasks (project_id, task_name, progress) VALUES (1, 'Data Export', 50);
INSERT INTO project_tasks (project_id, task_name, progress) VALUES (2, 'Moodboard', 80);

GRANT SELECT ON users TO viewer_user;
GRANT SELECT ON projects TO viewer_user;
GRANT SELECT ON departments TO viewer_user;

GRANT ALL PRIVILEGES ON TABLE users TO project_manager;
GRANT ALL PRIVILEGES ON TABLE departments TO project_manager;
GRANT ALL PRIVILEGES ON TABLE projects TO project_manager;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO project_manager;
GRANT ALL PRIVILEGES ON TABLE project_members TO project_manager;

ALTER TABLE users ADD COLUMN nickname VARCHAR(50);
ALTER TABLE users ADD COLUMN age INT;
ALTER TABLE projects ADD COLUMN version_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;

INSERT INTO users (username, email) SELECT 'extra_user_' || i, 'extra_' || i || '@test.com' FROM generate_series(1, 20) AS i;
INSERT INTO project_tasks (project_id, task_name, estimated_hours) SELECT 1, 'Task Item ' || i, i * 5 FROM generate_series(1, 20) AS i;
INSERT INTO projects (title, status) SELECT 'Legacy Project ' || i, 'archived' FROM generate_series(1, 5) AS i;

UPDATE users SET age = 30 WHERE username LIKE 'extra_user%';
UPDATE project_tasks SET progress = 100 WHERE progress < 50;
UPDATE projects SET status = 'completed' WHERE title LIKE 'Legacy Project%';

CREATE INDEX idx_user_name ON users(username);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_dept_name ON departments(dept_name);

COMMIT;