DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS project_manager;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    role VARCHAR(50),
    hired_date DATE,
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    join_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_title VARCHAR(100)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES users(id),
    content TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    project_id INTEGER REFERENCES projects(id),
    assignment_type VARCHAR(50),
    is_primary BOOLEAN DEFAULT FALSE,
    allocation_percentage INTEGER
);

CREATE ROLE project_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON users TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (name, code, location) VALUES ('Engineering', 'ENG', 'Building A');
INSERT INTO departments (name, code, location) VALUES ('Research', 'RND', 'Building B');
INSERT INTO departments (name, code, location) VALUES ('Marketing', 'MKT', 'Building C');
INSERT INTO departments (name, code, location) VALUES ('HR', 'HRM', 'Building D');
INSERT INTO departments (name, code, location) VALUES ('Operations', 'OPS', 'Building E');

INSERT INTO users (username, email, department_id, role, hired_date, salary, status) VALUES ('jdoe', 'jdoe@org.com', 1, 'Manager', '2020-01-01', 95000, 'active');
INSERT INTO users (username, email, department_id, role, hired_date, salary, status) VALUES ('asmith', 'asmith@org.com', 2, 'Analyst', '2021-03-15', 72000, 'active');
INSERT INTO users (username, email, department_id, role, hired_date, salary, status) VALUES ('bwayne', 'bwayne@org.com', 1, 'Developer', '2022-06-01', 88000, 'active');
INSERT INTO users (username, email, department_id, role, hired_date, salary, status) VALUES ('ckent', 'ckent@org.com', 3, 'Specialist', '2019-11-20', 65000, 'active');
INSERT INTO users (username, email, department_id, role, hired_date, salary, status) VALUES ('dprince', 'dprince@org.com', 5, 'Manager', '2020-09-10', 92000, 'active');

INSERT INTO projects (name, description, budget, start_date, end_date, manager_id, priority_level) VALUES ('Alpha', 'Project Alpha description', 50000.00, '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (name, description, budget, start_date, end_date, manager_id, priority_level) VALUES ('Beta', 'Project Beta description', 75000.00, '2023-02-01', '2024-02-01', 5, 2);
INSERT INTO projects (name, description, budget, start_date, end_date, manager_id, priority_level) VALUES ('Gamma', 'Project Gamma description', 120000.00, '2023-03-01', '2024-03-01', 1, 3);
INSERT INTO projects (name, description, budget, start_date, end_date, manager_id, priority_level) VALUES ('Delta', 'Project Delta description', 30000.00, '2023-04-01', '2023-06-01', 5, 1);
INSERT INTO projects (name, description, budget, start_date, end_date, manager_id, priority_level) VALUES ('Epsilon', 'Project Epsilon description', 45000.00, '2023-05-01', '2023-11-01', 1, 2);

INSERT INTO tasks (project_id, assigned_to, title, description, deadline, is_completed, estimated_hours, actual_hours, complexity_score) VALUES (1, 3, 'Task 1', 'Build backend', '2023-06-01 17:00:00+00', FALSE, 40, 0, 5);
INSERT INTO tasks (project_id, assigned_to, title, description, deadline, is_completed, estimated_hours, actual_hours, complexity_score) VALUES (1, 3, 'Task 2', 'Setup DB', '2023-06-15 17:00:00+00', TRUE, 20, 22, 3);
INSERT INTO tasks (project_id, assigned_to, title, description, deadline, is_completed, estimated_hours, actual_hours, complexity_score) VALUES (2, 2, 'Task 3', 'Data analysis', '2023-07-01 17:00:00+00', FALSE, 60, 0, 8);
INSERT INTO tasks (project_id, assigned_to, title, description, deadline, is_completed, estimated_hours, actual_hours, complexity_score) VALUES (3, 3, 'Task 4', 'UI implementation', '2023-08-01 17:00:00+00', FALSE, 50, 0, 7);
INSERT INTO tasks (project_id, assigned_to, title, description, deadline, is_completed, estimated_hours, actual_hours, complexity_score) VALUES (2, 4, 'Task 5', 'Market research', '2023-07-15 17:00:00+00', FALSE, 30, 0, 4);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Starting on this soon.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 3, 'Database schema finalized.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 2, 'Still gathering data.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 3, 'Progressing slowly.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 1, 'Need more design assets.');

INSERT INTO project_members (project_id, user_id, role_title) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role_title) VALUES (1, 3, 'Lead Developer');
INSERT INTO project_members (project_id, user_id, role_title) VALUES (2, 2, 'Lead Analyst');
INSERT INTO project_members (project_id, user_id, role_title) VALUES (2, 4, 'Research Assistant');
INSERT INTO project_members (project_id, user_id, role_title) VALUES (3, 1, 'Manager');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN effort_estimate_type VARCHAR(20);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE departments ADD COLUMN sector VARCHAR(100);
ALTER TABLE departments ADD COLUMN external_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN site_code VARCHAR(5);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(20);