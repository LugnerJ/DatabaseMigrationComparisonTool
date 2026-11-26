DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_roles;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    last_login TIMESTAMP,
    internal_code VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT NOT NULL,
    project_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    FOREIGN KEY (owner_id) REFERENCES users(user_id)
);

CREATE TABLE user_roles (
    role_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL,
    role_name VARCHAR(50) NOT NULL,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    task_name TEXT NOT NULL,
    priority INT DEFAULT 1,
    assigned_to INT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    description TEXT,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES users(user_id)
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON TABLE users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_user;
GRANT SELECT ON TABLE users TO reporting_user;
GRANT SELECT ON TABLE projects TO reporting_user;
GRANT SELECT ON TABLE project_tasks TO reporting_user;

INSERT INTO users (username, email, internal_code) VALUES ('admin', 'admin@example.com', 'ADM-001');
INSERT INTO projects (owner_id, project_name, start_date) VALUES (1, 'Alpha Migration', CURRENT_DATE);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Setup DB', 1);

ALTER TABLE users ADD COLUMN department_id INT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 5;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20) DEFAULT 'private';
ALTER TABLE project_tasks ADD COLUMN estimated_hours DECIMAL(10,2);
ALTER TABLE project_tasks ADD COLUMN actual_hours DECIMAL(10,2);
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE project_tasks ADD COLUMN status_code VARCHAR(10);
ALTER TABLE user_roles ADD COLUMN granted_by INT;

INSERT INTO users (username, email, internal_code) VALUES ('developer', 'dev@example.com', 'DEV-002');
INSERT INTO user_roles (user_id, role_name, granted_by) VALUES (2, 'developer', 1);
INSERT INTO projects (owner_id, project_name, start_date, category) VALUES (2, 'Beta Refactor', CURRENT_DATE, 'Software');
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (2, 'Fix Bugs', 2, 40.5);

INSERT INTO users (username, email, internal_code) VALUES ('tester', 'qa@example.com', 'QA-003');
INSERT INTO projects (owner_id, project_name, start_date, category) VALUES (1, 'Gamma Testing', CURRENT_DATE, 'QA');
INSERT INTO project_tasks (project_id, task_name, assigned_to, complexity_score) VALUES (3, 'Regression', 3, 10);

INSERT INTO users (username, email, internal_code) VALUES ('guest', 'guest@example.com', 'GUE-004');
INSERT INTO user_roles (user_id, role_name, granted_by) VALUES (4, 'observer', 1);

UPDATE projects SET status = 'active' WHERE project_id = 1;
UPDATE projects SET status = 'active' WHERE project_id = 2;
UPDATE users SET is_active = FALSE WHERE username = 'guest';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO reporting_user;

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);

ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;

INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Code Review', 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (2, 'Documentation', 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (3, 'UI Test', 3);

DELETE FROM project_tasks WHERE task_name = 'Placeholder';
UPDATE projects SET budget = 10000.00 WHERE project_id = 1;
UPDATE projects SET budget = 5000.00 WHERE project_id = 2;
UPDATE users SET account_balance = 500.00 WHERE user_id = 1;
UPDATE users SET account_balance = 250.50 WHERE user_id = 2;