DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS application_viewer;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    phone_number VARCHAR(50),
    department_code INT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT REFERENCES users(user_id),
    project_name VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(20, 2),
    priority_level INT,
    tags VARCHAR(255)
);

CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    category_name VARCHAR(100),
    classification_code VARCHAR(10),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_date DATE,
    access_level INT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(500),
    assigned_to INT REFERENCES users(user_id),
    status VARCHAR(50),
    due_date DATE,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    is_milestone BOOLEAN,
    complexity_score INT,
    notes TEXT,
    dependency_id INT
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_categories TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_manager;

GRANT SELECT ON users TO application_viewer;
GRANT SELECT ON projects TO application_viewer;
GRANT SELECT ON project_categories TO application_viewer;
GRANT SELECT ON project_members TO application_viewer;
GRANT SELECT ON project_tasks TO application_viewer;

ALTER TABLE users ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN configuration_data TEXT;
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);

INSERT INTO users (username, email, phone_number, department_code) VALUES ('admin_user', 'admin@internal.com', '1234567890', 100);
INSERT INTO projects (owner_id, project_name, description, budget) VALUES (1, 'Alpha Project', 'Core infrastructure', 500000.00);

INSERT INTO project_tasks (project_id, task_name, status, due_date) VALUES (1, 'Initialize Database', 'COMPLETED', '2023-12-01');
INSERT INTO project_tasks (project_id, task_name, status, due_date) VALUES (1, 'Configure Networking', 'IN_PROGRESS', '2024-01-15');
INSERT INTO project_tasks (project_id, task_name, status, due_date) VALUES (1, 'Security Audit', 'PENDING', '2024-02-01');

INSERT INTO project_categories (project_id, category_name) VALUES (1, 'Infrastructure');
INSERT INTO project_categories (project_id, category_name) VALUES (1, 'Security');

UPDATE users SET account_balance = 1000.00 WHERE username = 'admin_user';
UPDATE projects SET priority_level = 1 WHERE project_name = 'Alpha Project';

INSERT INTO users (username, email) VALUES ('temp_user_1', 'temp1@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_2', 'temp2@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_3', 'temp3@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_4', 'temp4@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_5', 'temp5@test.com');

INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 3, 'Analyst');

ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN effort_units VARCHAR(20);

CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_task_status ON project_tasks(status);
CREATE INDEX idx_user_email ON users(email);

INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Legacy Cleanup', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Documentation', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Refactoring', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Unit Testing', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Integration', 'PENDING');

ALTER TABLE users ADD COLUMN login_attempts INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN owner_department VARCHAR(100);

UPDATE users SET login_attempts = 0 WHERE is_active = TRUE;
UPDATE projects SET owner_department = 'Engineering' WHERE owner_id = 1;

INSERT INTO project_categories (project_id, category_name) VALUES (1, 'Management');
INSERT INTO project_categories (project_id, category_name) VALUES (1, 'Operations');

ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN priority_weight INT DEFAULT 1;

UPDATE users SET preferred_language = 'en-US' WHERE username = 'admin_user';
UPDATE project_tasks SET priority_weight = 5 WHERE task_name = 'Initialize Database';

INSERT INTO users (username, email) VALUES ('observer_1', 'obs1@test.com');
INSERT INTO users (username, email) VALUES ('observer_2', 'obs2@test.com');
INSERT INTO users (username, email) VALUES ('observer_3', 'obs3@test.com');
INSERT INTO users (username, email) VALUES ('observer_4', 'obs4@test.com');
INSERT INTO users (username, email) VALUES ('observer_5', 'obs5@test.com');

INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Final Review', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Deploy Stage', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Deploy Prod', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Maintenance', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Archiving', 'PENDING');

ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN added_by INT;

UPDATE projects SET risk_level = 'LOW' WHERE project_name = 'Alpha Project';
UPDATE project_members SET added_by = 1 WHERE user_id = 2;

CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_project_owner ON projects(owner_id);

INSERT INTO project_categories (project_id, category_name) VALUES (1, 'Cloud');
INSERT INTO project_categories (project_id, category_name) VALUES (1, 'Network');
INSERT INTO project_categories (project_id, category_name) VALUES (1, 'Security');

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN creation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

UPDATE users SET bio = 'System Administrator' WHERE username = 'admin_user';
UPDATE projects SET creation_timestamp = CURRENT_TIMESTAMP WHERE project_name = 'Alpha Project';

INSERT INTO users (username, email) VALUES ('audit_1', 'audit1@test.com');
INSERT INTO users (username, email) VALUES ('audit_2', 'audit2@test.com');
INSERT INTO users (username, email) VALUES ('audit_3', 'audit3@test.com');
INSERT INTO users (username, email) VALUES ('audit_4', 'audit4@test.com');
INSERT INTO users (username, email) VALUES ('audit_5', 'audit5@test.com');