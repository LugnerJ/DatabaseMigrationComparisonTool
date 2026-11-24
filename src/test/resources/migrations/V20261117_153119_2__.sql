DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS editor_role;
DROP ROLE IF EXISTS viewer_role;
DROP ROLE IF EXISTS migration_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50) DEFAULT 'active',
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES user_profiles(user_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    deadline DATE,
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role VARCHAR(100) DEFAULT 'contributor'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    task_name VARCHAR(500) NOT NULL,
    task_description TEXT,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_role;
CREATE ROLE editor_role;
CREATE ROLE viewer_role;

CREATE USER migration_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT, UPDATE ON projects TO editor_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO editor_role;

GRANT SELECT ON departments TO viewer_role;
GRANT SELECT ON user_profiles TO viewer_role;
GRANT SELECT ON projects TO viewer_role;
GRANT SELECT ON project_tasks TO viewer_role;

GRANT manager_role TO migration_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 100000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Operations', 400000.00);

INSERT INTO user_profiles (username, email, dept_id) VALUES ('alice', 'alice@company.com', 1);
INSERT INTO user_profiles (username, email, dept_id) VALUES ('bob', 'bob@company.com', 1);
INSERT INTO user_profiles (username, email, dept_id) VALUES ('charlie', 'charlie@company.com', 2);
INSERT INTO user_profiles (username, email, dept_id) VALUES ('dave', 'dave@company.com', 2);
INSERT INTO user_profiles (username, email, dept_id) VALUES ('eve', 'eve@company.com', 3);

INSERT INTO projects (owner_id, title, description, deadline, priority) VALUES (1, 'Cloud Migration', 'Move servers to cloud', '2025-12-31', 5);
INSERT INTO projects (owner_id, title, description, deadline, priority) VALUES (3, 'Rebrand Campaign', 'Global brand refresh', '2025-06-01', 4);
INSERT INTO projects (owner_id, title, description, deadline, priority) VALUES (5, 'HR Portal', 'Employee self-service tool', '2025-09-15', 3);

INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 1, 'Setup VPC', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 2, 'Database Migration', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (2, 3, 'Draft new logo', 15);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (2, 4, 'Update website', 30);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (3, 5, 'Design UI', 25);

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 4, 'Designer');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 5, 'Admin');

ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(200);
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;

UPDATE departments SET office_location = 'Building A' WHERE dept_id = 1;
UPDATE departments SET office_location = 'Building B' WHERE dept_id = 2;
UPDATE departments SET office_location = 'Building C' WHERE dept_id = 3;
UPDATE departments SET office_location = 'Building D' WHERE dept_id = 4;
UPDATE departments SET office_location = 'Building E' WHERE dept_id = 5;

UPDATE projects SET category = 'Infrastructure' WHERE project_id = 1;
UPDATE projects SET category = 'Marketing' WHERE project_id = 2;
UPDATE projects SET category = 'Administrative' WHERE project_id = 3;

UPDATE project_tasks SET due_date = '2025-11-01' WHERE task_id = 1;
UPDATE project_tasks SET due_date = '2025-11-15' WHERE task_id = 2;
UPDATE project_tasks SET due_date = '2025-05-01' WHERE task_id = 3;
UPDATE project_tasks SET due_date = '2025-05-15' WHERE task_id = 4;
UPDATE project_tasks SET due_date = '2025-08-01' WHERE task_id = 5;

UPDATE user_profiles SET internal_rank = 1 WHERE user_id = 1;
UPDATE user_profiles SET internal_rank = 2 WHERE user_id = 2;
UPDATE user_profiles SET internal_rank = 3 WHERE user_id = 3;
UPDATE user_profiles SET internal_rank = 4 WHERE user_id = 4;
UPDATE user_profiles SET internal_rank = 5 WHERE user_id = 5;

-- End of migration script for core entity management in PostgreSQL 16