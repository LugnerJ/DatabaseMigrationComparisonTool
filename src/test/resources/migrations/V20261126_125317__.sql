DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS analyst_user;

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_code VARCHAR(10)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    role_name VARCHAR(100),
    joined_date TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_score INTEGER,
    assigned_to INTEGER REFERENCES users_auth(user_id),
    deadline DATE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_user_id INTEGER REFERENCES users_auth(user_id),
    created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_worker_id INTEGER REFERENCES users_auth(user_id),
    assignment_start DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON users_auth TO developer_user;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO developer_user;
GRANT SELECT ON users_auth TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO users_auth (username, email, access_level) VALUES ('admin_sys', 'admin@corp.com', 10);
INSERT INTO users_auth (username, email, access_level) VALUES ('dev_one', 'dev1@corp.com', 5);
INSERT INTO users_auth (username, email, access_level) VALUES ('analyst_one', 'ana1@corp.com', 2);

INSERT INTO projects (project_name, budget, start_date, status) VALUES ('Alpha Project', 50000.00, '2023-01-01', 'active');
INSERT INTO projects (project_name, budget, start_date, status) VALUES ('Beta Project', 75000.00, '2023-06-01', 'pending');
INSERT INTO projects (project_name, budget, start_date, status) VALUES ('Gamma Project', 120000.00, '2024-01-10', 'planned');

INSERT INTO project_tasks (project_id, task_description, priority_score, assigned_to, estimated_hours) VALUES (1, 'Initial Setup', 10, 2, 40);
INSERT INTO project_tasks (project_id, task_description, priority_score, assigned_to, estimated_hours) VALUES (1, 'Documentation', 5, 2, 20);
INSERT INTO project_tasks (project_id, task_description, priority_score, assigned_to, estimated_hours) VALUES (2, 'Infrastructure', 8, 2, 100);

ALTER TABLE users_auth ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN status_label VARCHAR(30);
ALTER TABLE project_assignments ADD COLUMN note TEXT;

INSERT INTO task_comments (task_id, comment_text, author_user_id, created_at) VALUES (1, 'Started work on alpha', 2, CURRENT_TIMESTAMP);
INSERT INTO task_comments (task_id, comment_text, author_user_id, created_at) VALUES (2, 'Pending review', 2, CURRENT_TIMESTAMP);

INSERT INTO project_assignments (task_id, assigned_worker_id, assignment_start) VALUES (1, 2, '2023-01-02');
INSERT INTO project_assignments (task_id, assigned_worker_id, assignment_start) VALUES (2, 2, '2023-01-05');

ALTER TABLE projects RENAME COLUMN department_code TO dept_id;
ALTER TABLE users_auth RENAME COLUMN access_level TO permission_group;
ALTER TABLE project_tasks RENAME COLUMN status_label TO current_phase;

UPDATE projects SET status = 'completed' WHERE project_name = 'Alpha Project';
UPDATE project_tasks SET current_phase = 'finalized' WHERE task_id = 1;
UPDATE users_auth SET is_active = FALSE WHERE username = 'admin_sys';
UPDATE projects SET budget = budget * 1.1 WHERE status = 'active';

DELETE FROM task_comments WHERE comment_id = 1;
DELETE FROM project_assignments WHERE is_completed = TRUE;

INSERT INTO users_auth (username, email, permission_group) VALUES ('guest', 'guest@corp.com', 0);
INSERT INTO projects (project_name, budget) VALUES ('Temporary Cleanup', 0.00);

ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE users_auth ALTER COLUMN email SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_description SET NOT NULL;