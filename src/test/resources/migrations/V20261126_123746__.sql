DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_status_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10)
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    internal_rating INT DEFAULT 0
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    lead_user_id INT REFERENCES users(id),
    priority_level SMALLINT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(500) NOT NULL,
    assigned_to INT REFERENCES users(id),
    due_date TIMESTAMP,
    estimated_hours INT,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_status_history (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    old_status BOOLEAN,
    new_status BOOLEAN,
    change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    commenter_id INT REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users(id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments, users, projects, tasks, task_status_history, task_comments, project_assignments TO manager_role;
GRANT developer_user TO manager_role;

INSERT INTO departments (department_name, budget, location_code) VALUES ('Engineering', 500000.00, 'US-NY');
INSERT INTO departments (department_name, budget, location_code) VALUES ('Product', 250000.00, 'US-CA');
INSERT INTO departments (department_name, budget, location_code) VALUES ('Marketing', 150000.00, 'UK-LDN');
INSERT INTO departments (department_name, budget, location_code) VALUES ('Sales', 300000.00, 'US-TX');
INSERT INTO departments (department_name, budget, location_code) VALUES ('HR', 100000.00, 'DE-BER');

INSERT INTO users (username, email, department_id, internal_rating) VALUES ('alice_mgr', 'alice@company.com', 1, 9);
INSERT INTO users (username, email, department_id, internal_rating) VALUES ('bob_dev', 'bob@company.com', 1, 7);
INSERT INTO users (username, email, department_id, internal_rating) VALUES ('charlie_pm', 'charlie@company.com', 2, 8);
INSERT INTO users (username, email, department_id, internal_rating) VALUES ('dave_mkt', 'dave@company.com', 3, 6);
INSERT INTO users (username, email, department_id, internal_rating) VALUES ('eve_hr', 'eve@company.com', 5, 9);

INSERT INTO projects (project_name, start_date, lead_user_id, priority_level) VALUES ('Migration Alpha', '2023-01-01', 1, 1);
INSERT INTO projects (project_name, start_date, lead_user_id, priority_level) VALUES ('UI Refresh', '2023-03-15', 3, 2);
INSERT INTO projects (project_name, start_date, lead_user_id, priority_level) VALUES ('Security Audit', '2023-06-01', 1, 1);

INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Initial Setup', 2, 10);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Database Schema', 2, 20);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (2, 'Design System', 2, 40);

INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (1, 1, 'Looks good.');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (2, 2, 'Working on it.');

INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Primary Developer');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 2, 'Designer');

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN severity_score INT;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE users SET internal_rating = internal_rating + 1 WHERE department_id = 1;
UPDATE tasks SET severity_score = 5 WHERE estimated_hours > 15;
UPDATE projects SET is_archived = TRUE WHERE start_date < '2023-02-01';
UPDATE task_comments SET comment_text = UPPER(comment_text);
UPDATE departments SET budget = budget * 1.05 WHERE department_name = 'Engineering';

DELETE FROM task_comments WHERE comment_text LIKE '%TEST%';
DELETE FROM project_assignments WHERE role_description = 'Junior';
DELETE FROM users WHERE username = 'temp_user';

INSERT INTO users (username, email, department_id, internal_rating) VALUES ('fiona_eng', 'fiona@company.com', 1, 5);
INSERT INTO users (username, email, department_id, internal_rating) VALUES ('george_sales', 'george@company.com', 4, 4);
INSERT INTO projects (project_name, start_date, lead_user_id, priority_level) VALUES ('Q4 Sales Plan', '2023-10-01', 6, 3);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (4, 'Prepare Reports', 6, 12);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Refactor Models', 6, 30);
INSERT INTO task_status_history (task_id, old_status, new_status) VALUES (1, FALSE, TRUE);
INSERT INTO task_status_history (task_id, old_status, new_status) VALUES (2, FALSE, TRUE);
INSERT INTO task_status_history (task_id, old_status, new_status) VALUES (3, FALSE, FALSE);

ALTER TABLE users ALTER COLUMN username SET DATA TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(500);
ALTER TABLE tasks ALTER COLUMN tags SET DEFAULT 'general';
ALTER TABLE departments ALTER COLUMN location_code SET DEFAULT 'UNKNOWN';
ALTER TABLE project_assignments ALTER COLUMN role_description SET DEFAULT 'Contributor';

UPDATE users SET bio = 'Senior Software Engineer with 5 years experience.' WHERE username = 'alice_mgr';
UPDATE users SET bio = 'Full stack developer focused on efficiency.' WHERE username = 'bob_dev';
UPDATE projects SET priority_level = 1 WHERE project_name LIKE '%Security%';
UPDATE tasks SET tags = 'high-priority' WHERE severity_score >= 5;
UPDATE departments SET location_code = 'US-HQ' WHERE department_name = 'Engineering';
UPDATE users SET phone_number = '555-0101' WHERE username = 'alice_mgr';
UPDATE users SET phone_number = '555-0102' WHERE username = 'bob_dev';
UPDATE tasks SET is_completed = TRUE WHERE id = 1;
UPDATE tasks SET is_completed = TRUE WHERE id = 2;

INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (3, 2, 'Pending assets from PM.');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (4, 6, 'Analysis complete.');

SELECT * FROM users;
SELECT * FROM projects WHERE is_archived = FALSE;
SELECT * FROM tasks WHERE due_date IS NULL;