DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_manager;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    headcount_limit INTEGER DEFAULT 100
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    role VARCHAR(50) DEFAULT 'employee',
    joined_date DATE DEFAULT CURRENT_DATE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    designation VARCHAR(100),
    employment_type VARCHAR(20),
    is_lead BOOLEAN DEFAULT FALSE,
    salary_grade INTEGER
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES users(id),
    priority_level INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(id),
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_body TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE app_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_manager;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Design', 'DSN');
INSERT INTO departments (name, code) VALUES ('Product', 'PRD');

INSERT INTO users (username, email, password_hash, department_id) VALUES ('alice', 'alice@company.com', 'hash_a', 1);
INSERT INTO users (username, email, password_hash, department_id) VALUES ('bob', 'bob@company.com', 'hash_b', 2);
INSERT INTO users (username, email, password_hash, department_id) VALUES ('charlie', 'charlie@company.com', 'hash_c', 3);

INSERT INTO projects (project_name, budget, manager_id) VALUES ('Apollo', 50000.00, 1);
INSERT INTO projects (project_name, budget, manager_id) VALUES ('Zeus', 75000.00, 1);

INSERT INTO tasks (project_id, title, assigned_to) VALUES (1, 'Initial Setup', 2);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (1, 'Database Design', 3);

INSERT INTO team_members (user_id, designation, salary_grade) VALUES (2, 'Frontend Dev', 4);
INSERT INTO team_members (user_id, designation, salary_grade) VALUES (3, 'UI Expert', 5);

INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Looks good');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 2, 'Starting work now');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 3, 'Designing schemas');

INSERT INTO project_assignments (project_id, user_id) VALUES (1, 2);
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 3);
INSERT INTO project_assignments (project_id, user_id) VALUES (2, 2);

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;

INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO departments (name, code) VALUES ('HR', 'HRD');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('IT', 'ITS');

INSERT INTO projects (project_name, budget, manager_id) VALUES ('Hermes', 120000.00, 2);
INSERT INTO projects (project_name, budget, manager_id) VALUES ('Gaia', 95000.00, 3);

INSERT INTO tasks (project_id, title, assigned_to) VALUES (2, 'Marketing Campaign', 1);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (2, 'Sales Outreach', 2);

INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 1, 'Pending review');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 3, 'Approved');

INSERT INTO project_assignments (project_id, user_id) VALUES (2, 1);
INSERT INTO project_assignments (project_id, user_id) VALUES (2, 3);

UPDATE users SET role = 'admin' WHERE username = 'alice';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'alice';

ALTER TABLE team_members ADD COLUMN joined_on TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN severity INTEGER DEFAULT 1;

INSERT INTO users (username, email, password_hash, department_id) VALUES ('dave', 'dave@company.com', 'hash_d', 4);
INSERT INTO users (username, email, password_hash, department_id) VALUES ('eve', 'eve@company.com', 'hash_e', 5);

INSERT INTO team_members (user_id, designation, salary_grade) VALUES (4, 'Marketing Lead', 6);
INSERT INTO team_members (user_id, designation, salary_grade) VALUES (5, 'IT Admin', 3);

INSERT INTO tasks (project_id, title, assigned_to) VALUES (1, 'Refactoring', 2);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (1, 'Security Audit', 3);

INSERT INTO project_assignments (project_id, user_id) VALUES (1, 4);
INSERT INTO project_assignments (project_id, user_id) VALUES (2, 5);

INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (3, 2, 'Refactoring in progress');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (4, 3, 'Audit scheduled');

UPDATE projects SET status = 'IN_PROGRESS' WHERE project_name = 'Apollo';
UPDATE projects SET status = 'PLANNED' WHERE project_name = 'Gaia';

INSERT INTO departments (name, code) VALUES ('Legal', 'LGL');
INSERT INTO departments (name, code) VALUES ('Logistics', 'LOG');
INSERT INTO departments (name, code) VALUES ('Support', 'SUP');

INSERT INTO users (username, email, password_hash, department_id) VALUES ('frank', 'frank@company.com', 'hash_f', 6);
INSERT INTO users (username, email, password_hash, department_id) VALUES ('grace', 'grace@company.com', 'hash_g', 7);

INSERT INTO tasks (project_id, title, assigned_to) VALUES (2, 'Legal compliance', 4);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (1, 'Shipment Tracking', 5);

INSERT INTO project_assignments (project_id, user_id) VALUES (2, 4);
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 5);

INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 4, 'Compliance check passed');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (3, 5, 'Tracking integration ready');

UPDATE users SET joined_date = '2023-01-01' WHERE username = 'bob';
UPDATE users SET joined_date = '2023-06-15' WHERE username = 'charlie';

ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'OPEN';

INSERT INTO team_members (user_id, designation, salary_grade) VALUES (1, 'CTO', 10);