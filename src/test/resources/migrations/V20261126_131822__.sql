DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_admin;
DROP USER IF EXISTS project_viewer;

CREATE USER project_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);

GRANT SELECT ON users, departments, projects, project_members, project_tasks TO project_viewer;
GRANT ALL PRIVILEGES ON users, departments, projects, project_members, project_tasks TO project_admin;

INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (2, 'Sales', 250000.00, 'Building B');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (3, 'Marketing', 150000.00, 'Building C');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (4, 'HR', 100000.00, 'Building D');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (5, 'Legal', 300000.00, 'Building E');

INSERT INTO users (user_id, username, email) VALUES (1, 'alice', 'alice@example.com');
INSERT INTO users (user_id, username, email) VALUES (2, 'bob', 'bob@example.com');
INSERT INTO users (user_id, username, email) VALUES (3, 'charlie', 'charlie@example.com');
INSERT INTO users (user_id, username, email) VALUES (4, 'david', 'david@example.com');
INSERT INTO users (user_id, username, email) VALUES (5, 'eve', 'eve@example.com');

INSERT INTO projects (project_id, dept_id, project_name, status) VALUES (1, 1, 'Database Migration', 'Active');
INSERT INTO projects (project_id, dept_id, project_name, status) VALUES (2, 1, 'Cloud Infrastructure', 'Planned');
INSERT INTO projects (project_id, dept_id, project_name, status) VALUES (3, 2, 'Sales CRM Implementation', 'Active');
INSERT INTO projects (project_id, dept_id, project_name, status) VALUES (4, 3, 'Brand Relaunch', 'Paused');
INSERT INTO projects (project_id, dept_id, project_name, status) VALUES (5, 5, 'Compliance Audit', 'Active');

INSERT INTO project_members (member_id, project_id, user_id, role) VALUES (1, 1, 1, 'Lead Developer');
INSERT INTO project_members (member_id, project_id, user_id, role) VALUES (2, 1, 2, 'QA Engineer');
INSERT INTO project_members (member_id, project_id, user_id, role) VALUES (3, 2, 1, 'Architect');
INSERT INTO project_members (member_id, project_id, user_id, role) VALUES (4, 3, 3, 'Sales Manager');
INSERT INTO project_members (member_id, project_id, user_id, role) VALUES (5, 5, 4, 'Legal Consultant');

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (1, 1, 1, 'Define schema', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (2, 1, 2, 'Test connection', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (3, 3, 3, 'Client outreach', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (4, 5, 4, 'Document legal risks', 3);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (5, 2, 1, 'Provision servers', 2);

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_members ADD COLUMN join_date DATE;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);