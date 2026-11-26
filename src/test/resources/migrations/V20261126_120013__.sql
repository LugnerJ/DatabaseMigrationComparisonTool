DROP TABLE IF EXISTS task_tags;
DROP TABLE IF EXISTS tags;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS configuration;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INT DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    department_code VARCHAR(10),
    is_completed BOOLEAN DEFAULT FALSE,
    project_lead_id INT REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority INT DEFAULT 1,
    estimated_hours INT,
    actual_hours INT,
    due_date DATE
);

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@example.com');

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO project_manager;
GRANT SELECT ON TABLE users TO data_analyst;
GRANT SELECT ON TABLE projects TO data_analyst;
GRANT SELECT ON TABLE project_tasks TO data_analyst;

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN assigned_user_id INT;

INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Migration Alpha', '2023-01-01', 50000.00, 'OPEN');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Migration Beta', '2023-06-01', 75000.00, 'OPEN');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Migration Gamma', '2023-09-01', 25000.00, 'CLOSED');

INSERT INTO project_tasks (task_description, priority, status) VALUES ('Database schema design', 1, 'IN_PROGRESS');
INSERT INTO project_tasks (task_description, priority, status) VALUES ('Data cleanup', 2, 'OPEN');
INSERT INTO project_tasks (task_description, priority, status) VALUES ('User documentation', 3, 'OPEN');
INSERT INTO project_tasks (task_description, priority, status) VALUES ('Security audit', 1, 'OPEN');

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET budget = budget * 1.10 WHERE status = 'OPEN';
UPDATE project_tasks SET priority = 1 WHERE priority > 5;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation VARCHAR(10),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_exec VARCHAR(50)
);

CREATE TABLE configuration (
    config_key VARCHAR(50) PRIMARY KEY,
    config_value VARCHAR(255),
    is_encrypted BOOLEAN DEFAULT FALSE
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100)
);

CREATE TABLE tags (
    tag_id SERIAL PRIMARY KEY,
    tag_name VARCHAR(50)
);

CREATE TABLE task_tags (
    task_id INT REFERENCES project_tasks(task_id),
    tag_id INT REFERENCES tags(tag_id),
    PRIMARY KEY (task_id, tag_id)
);

INSERT INTO categories (category_name) VALUES ('Infrastructure');
INSERT INTO categories (category_name) VALUES ('Development');
INSERT INTO categories (category_name) VALUES ('Maintenance');

INSERT INTO tags (tag_name) VALUES ('urgent');
INSERT INTO tags (tag_name) VALUES ('backend');
INSERT INTO tags (tag_name) VALUES ('frontend');

INSERT INTO configuration (config_key, config_value) VALUES ('MAX_RETRY', '3');
INSERT INTO configuration (config_key, config_value) VALUES ('TIMEOUT_SECONDS', '30');

ALTER TABLE projects ADD COLUMN category_id INT;
ALTER TABLE users ADD COLUMN department_id INT;

SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;