DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS service_user;
DROP ROLE IF EXISTS admin;
DROP ROLE IF EXISTS dev1;
DROP ROLE IF EXISTS dev2;
DROP ROLE IF EXISTS dev3;
DROP ROLE IF EXISTS dev4;
DROP ROLE IF EXISTS dev5;
CREATE ROLE admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE dev1 WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE dev2 WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE dev3 WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE dev4 WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE dev5 WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    head_user_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES users(user_id)
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE service_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users, departments, projects, project_members, project_tasks TO manager_role;
GRANT SELECT ON users, departments, projects, project_members, project_tasks TO developer_role;
INSERT INTO users (username, email, full_name, access_level) VALUES ('admin', 'admin@corp.com', 'System Administrator', 10);
INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO projects (project_name, dept_id, status) VALUES ('Migration Alpha', 1, 'In Progress');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Setup DB Schema', 1, 40);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
INSERT INTO users (username, email, full_name, access_level) VALUES ('dev1', 'dev1@corp.com', 'Developer One', 2);
INSERT INTO users (username, email, full_name, access_level) VALUES ('dev2', 'dev2@corp.com', 'Developer Two', 2);
INSERT INTO users (username, email, full_name, access_level) VALUES ('dev3', 'dev3@corp.com', 'Developer Three', 2);
INSERT INTO users (username, email, full_name, access_level) VALUES ('dev4', 'dev4@corp.com', 'Developer Four', 2);
INSERT INTO users (username, email, full_name, access_level) VALUES ('dev5', 'dev5@corp.com', 'Developer Five', 2);
INSERT INTO project_members (project_id, user_id, role_description) VALUES (1, 2, 'Backend');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (1, 3, 'Frontend');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (1, 4, 'QA');
UPDATE projects SET status = 'Active', priority_rank = 1 WHERE project_name = 'Migration Alpha';
UPDATE departments SET description = 'Main Engineering Hub' WHERE dept_name = 'Engineering';
GRANT manager_role TO admin;
GRANT developer_role TO dev1;
GRANT developer_role TO dev2;
GRANT developer_role TO dev3;
GRANT developer_role TO dev4;
GRANT developer_role TO dev5;
CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    user_name VARCHAR(100)
);
INSERT INTO audit_log (table_name, action_type, user_name) VALUES ('users', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, user_name) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, user_name) VALUES ('departments', 'INSERT', 'admin');
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE project_members ADD COLUMN hours_logged INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2)