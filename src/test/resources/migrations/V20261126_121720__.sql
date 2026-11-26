DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(20) DEFAULT 'active',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES users(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planning'
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    assignee_id INTEGER REFERENCES users(id),
    completed BOOLEAN DEFAULT FALSE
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
    hours_allocated NUMERIC(8, 2),
    is_billable BOOLEAN DEFAULT TRUE
);
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE ON users TO app_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_admin;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_admin;
GRANT SELECT ON departments TO app_user;
GRANT SELECT ON users TO app_user;
GRANT SELECT ON projects TO app_user;
GRANT SELECT ON project_members TO app_user;
GRANT SELECT ON tasks TO app_user;
GRANT SELECT ON task_comments TO app_user;
GRANT SELECT ON project_assignments TO app_user;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Product', 'PROD');
INSERT INTO departments (name, code) VALUES ('Sales', 'SALES');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('HR', 'HR');
INSERT INTO users (username, email, department_id) VALUES ('alice', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob', 'bob@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('charlie', 'charlie@company.com', 2);
INSERT INTO users (username, email, department_id) VALUES ('dave', 'dave@company.com', 3);
INSERT INTO users (username, email, department_id) VALUES ('eve', 'eve@company.com', 4);
INSERT INTO projects (name, manager_id, budget) VALUES ('Cloud Migration', 1, 50000.00);
INSERT INTO projects (name, manager_id, budget) VALUES ('Website Redesign', 3, 25000.00);
INSERT INTO projects (name, manager_id, budget) VALUES ('Sales Automation', 4, 75000.00);
INSERT INTO tasks (project_id, title, assignee_id) VALUES (1, 'Setup DB', 1);
INSERT INTO tasks (project_id, title, assignee_id) VALUES (1, 'Configure Networking', 2);
INSERT INTO tasks (project_id, title, assignee_id) VALUES (2, 'UX Mockups', 3);
INSERT INTO tasks (project_id, title, assignee_id) VALUES (3, 'Lead Generation', 4);
INSERT INTO project_assignments (user_id, project_id, hours_allocated) VALUES (1, 1, 120.5);
INSERT INTO project_assignments (user_id, project_id, hours_allocated) VALUES (2, 1, 80.0);
INSERT INTO project_assignments (user_id, project_id, hours_allocated) VALUES (3, 2, 40.0);
INSERT INTO project_assignments (user_id, project_id, hours_allocated) VALUES (4, 3, 200.0);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Starting database setup');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Waiting for network access');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 3, 'Mockups are ready');
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 4, 'Initial contact made');
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20) DEFAULT 'low';
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER REFERENCES users(id);
ALTER TABLE project_members ADD COLUMN capacity_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN effort_estimate NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_members ADD COLUMN vacation_dates VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);