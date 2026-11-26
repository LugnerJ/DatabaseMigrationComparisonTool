DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_read_only_user;
DROP USER IF EXISTS app_admin_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users_app (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20) DEFAULT 'active',
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users_app(user_id),
    priority INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users_app(user_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER DEFAULT 0
);

CREATE USER app_read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin_user;

INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (1, 'Engineering', 'ENG');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (2, 'Design', 'DES');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (3, 'Marketing', 'MKT');

INSERT INTO users_app (user_id, username, email, dept_id) VALUES (101, 'alice_eng', 'alice@company.com', 1);
INSERT INTO users_app (user_id, username, email, dept_id) VALUES (102, 'bob_des', 'bob@company.com', 2);
INSERT INTO users_app (user_id, username, email, dept_id) VALUES (103, 'charlie_mkt', 'charlie@company.com', 3);

INSERT INTO projects (project_id, project_name, start_date, manager_id) VALUES (1, 'Alpha', '2023-01-01', 101);
INSERT INTO projects (project_id, project_name, start_date, manager_id) VALUES (2, 'Beta', '2023-06-01', 102);

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, estimated_hours) VALUES (1, 1, 'Design Database', 101, 40);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, estimated_hours) VALUES (2, 1, 'API Setup', 101, 80);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, estimated_hours) VALUES (3, 2, 'UI Prototyping', 102, 120);

ALTER TABLE users_app ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_app ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);

INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (4, 'Human Resources', 'HR');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (5, 'Finance', 'FIN');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (6, 'Operations', 'OPS');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (7, 'Sales', 'SLS');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (8, 'Customer Support', 'SUP');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (9, 'Legal', 'LEG');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (10, 'Security', 'SEC');

INSERT INTO users_app (user_id, username, email, dept_id) VALUES (104, 'dave_hr', 'dave@company.com', 4);
INSERT INTO users_app (user_id, username, email, dept_id) VALUES (105, 'eve_fin', 'eve@company.com', 5);
INSERT INTO users_app (user_id, username, email, dept_id) VALUES (106, 'frank_ops', 'frank@company.com', 6);
INSERT INTO users_app (user_id, username, email, dept_id) VALUES (107, 'grace_sls', 'grace@company.com', 7);
INSERT INTO users_app (user_id, username, email, dept_id) VALUES (108, 'heidi_sup', 'heidi@company.com', 8);
INSERT INTO users_app (user_id, username, email, dept_id) VALUES (109, 'ivan_leg', 'ivan@company.com', 9);
INSERT INTO users_app (user_id, username, email, dept_id) VALUES (110, 'judy_sec', 'judy@company.com', 10);

INSERT INTO projects (project_id, project_name, start_date, manager_id) VALUES (3, 'Gamma', '2024-01-01', 103);
INSERT INTO projects (project_id, project_name, start_date, manager_id) VALUES (4, 'Delta', '2024-02-01', 104);
INSERT INTO projects (project_id, project_name, start_date, manager_id) VALUES (5, 'Epsilon', '2024-03-01', 105);
INSERT INTO projects (project_id, project_name, start_date, manager_id) VALUES (6, 'Zeta', '2024-04-01', 106);
INSERT INTO projects (project_id, project_name, start_date, manager_id) VALUES (7, 'Eta', '2024-05-01', 107);

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, estimated_hours) VALUES (4, 3, 'Market Analysis', 103, 50);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, estimated_hours) VALUES (5, 4, 'Compliance Review', 104, 30);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, estimated_hours) VALUES (6, 5, 'Budget Audit', 105, 60);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, estimated_hours) VALUES (7, 6, 'Logistics Plan', 106, 45);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, estimated_hours) VALUES (8, 7, 'Sales Target', 107, 20);

ALTER TABLE users_app ALTER COLUMN first_name SET DEFAULT 'Unknown';
ALTER TABLE users_app ALTER COLUMN last_name SET DEFAULT 'Unknown';
ALTER TABLE project_tasks ALTER COLUMN completion_percentage SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 1;

UPDATE users_app SET phone_number = '555-0001' WHERE user_id = 101;
UPDATE users_app SET phone_number = '555-0002' WHERE user_id = 102;
UPDATE users_app SET phone_number = '555-0003' WHERE user_id = 103;
UPDATE users_app SET phone_number = '555-0004' WHERE user_id = 104;
UPDATE users_app SET phone_number = '555-0005' WHERE user_id = 105;
UPDATE users_app SET phone_number = '555-0006' WHERE user_id = 106;
UPDATE users_app SET phone_number = '555-0007' WHERE user_id = 107;
UPDATE users_app SET phone_number = '555-0008' WHERE user_id = 108;
UPDATE users_app SET phone_number = '555-0009' WHERE user_id = 109;
UPDATE users_app SET phone_number = '555-0010' WHERE user_id = 110;

UPDATE projects SET description = 'Main alpha infrastructure' WHERE project_id = 1;
UPDATE projects SET description = 'Redesign of front end' WHERE project_id = 2;
UPDATE projects SET description = 'Q1 Marketing outreach' WHERE project_id = 3;
UPDATE projects SET description = 'Policy documentation' WHERE project_id = 4;
UPDATE projects SET description = 'Annual fiscal review' WHERE project_id = 5;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM app_read_only_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only_user;
GRANT USAGE ON SCHEMA public TO app_read_only_user;
GRANT USAGE ON SCHEMA public TO app_admin_user;