DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'active',
    last_login TIMESTAMP,
    bio TEXT,
    preferences TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES user_profiles(id),
    department_id INTEGER REFERENCES departments(id),
    priority INTEGER,
    budget_allocation NUMERIC(15, 2)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES user_profiles(id),
    task_name VARCHAR(500),
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON user_profiles TO manager_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT developer_role TO app_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Operations', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Research', 750000.00);
INSERT INTO departments (name, budget) VALUES ('Support', 150000.00);

INSERT INTO user_profiles (username, email, department_id) VALUES ('alice_dev', 'alice@company.com', 1);
INSERT INTO user_profiles (username, email, department_id) VALUES ('bob_manager', 'bob@company.com', 1);
INSERT INTO user_profiles (username, email, department_id) VALUES ('charlie_dev', 'charlie@company.com', 1);
INSERT INTO user_profiles (username, email, department_id) VALUES ('diana_ops', 'diana@company.com', 3);
INSERT INTO user_profiles (username, email, department_id) VALUES ('edward_res', 'edward@company.com', 4);

INSERT INTO projects (title, manager_id, department_id, priority) VALUES ('Cloud Migration', 2, 1, 1);
INSERT INTO projects (title, manager_id, department_id, priority) VALUES ('Market Analysis', 2, 2, 2);
INSERT INTO projects (title, manager_id, department_id, priority) VALUES ('Internal Tooling', 2, 1, 3);

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead Dev');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Dev');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 4, 'Consultant');

INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 1, 'Setup Kubernetes', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 3, 'Migrate Database Schema', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (3, 1, 'Refactor Auth Service', 15);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (3, 3, 'Update API Documentation', 5);

ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE user_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hours_spent INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN hire_date DATE;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;

UPDATE projects SET status = 'active' WHERE id = 1;
UPDATE projects SET phase = 'initiation' WHERE id = 2;
UPDATE user_profiles SET status = 'active' WHERE status IS NULL;
UPDATE project_tasks SET priority_level = 1 WHERE estimated_hours > 30;
UPDATE departments SET location = 'Building A' WHERE id = 1;
UPDATE departments SET location = 'Building B' WHERE id = 2;
UPDATE departments SET location = 'Building C' WHERE id = 3;
UPDATE project_members SET hours_spent = 10 WHERE user_id = 1;
UPDATE project_tasks SET blocker_id = NULL;
UPDATE projects SET external_reference_id = 'REF-001' WHERE id = 1;

INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) SELECT id, manager_id, 'Review ' || title, 5 FROM projects;
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 2, 'Final Signoff', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (2, 4, 'Initial Report', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (3, 1, 'Bug Fix', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (3, 3, 'Testing', 8);