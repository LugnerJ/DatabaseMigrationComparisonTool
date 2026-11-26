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
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT,
    phone_number VARCHAR(20)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES users(user_id),
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    description TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    severity_level VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE users ADD COLUMN department_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE projects ADD COLUMN created_by INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO project_viewer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_admin;

INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@corp.com', 'System Administrator');
INSERT INTO departments (dept_name, location) VALUES ('Engineering', 'Building A');
INSERT INTO projects (project_name, start_date, status) VALUES ('Migration Project', CURRENT_DATE, 'active');

INSERT INTO users (username, email, bio) VALUES ('dev_one', 'dev1@corp.com', 'Backend Developer');
INSERT INTO users (username, email, bio) VALUES ('dev_two', 'dev2@corp.com', 'Frontend Developer');
INSERT INTO users (username, email, bio) VALUES ('manager_one', 'mgr1@corp.com', 'Project Manager');

INSERT INTO departments (dept_name, location) VALUES ('Human Resources', 'Building B');
INSERT INTO departments (dept_name, location) VALUES ('Marketing', 'Building C');
INSERT INTO departments (dept_name, location) VALUES ('Finance', 'Building D');

INSERT INTO projects (project_name, start_date, status, priority) VALUES ('Cloud Infra', '2023-01-01', 'done', 5);
INSERT INTO projects (project_name, start_date, status, priority) VALUES ('Mobile App', '2023-06-01', 'active', 3);
INSERT INTO projects (project_name, start_date, status, priority) VALUES ('Data Pipeline', '2023-09-01', 'planned', 2);

INSERT INTO project_tasks (task_title, task_description, priority_score) VALUES ('Initial Setup', 'Initialize server environment', 10);
INSERT INTO project_tasks (task_title, task_description, priority_score) VALUES ('DB Schema', 'Define table structures', 9);
INSERT INTO project_tasks (task_title, task_description, priority_score) VALUES ('Auth Module', 'Implement user login', 8);
INSERT INTO project_tasks (task_title, task_description, priority_score) VALUES ('UI Design', 'Create wireframes', 7);
INSERT INTO project_tasks (task_title, task_description, priority_score) VALUES ('API Gateway', 'Setup nginx routes', 6);

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Contributor');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Lead');

UPDATE users SET bio = 'Senior Backend Architect' WHERE username = 'dev_one';
UPDATE departments SET budget = 50000.00 WHERE dept_name = 'Engineering';
UPDATE projects SET status = 'completed' WHERE project_name = 'Cloud Infra';
UPDATE project_tasks SET is_completed = TRUE WHERE priority_score > 8;

INSERT INTO users (username, email, bio) VALUES ('temp_user', 'temp@corp.com', 'Temporary Access');
INSERT INTO departments (dept_name, location) VALUES ('Logistics', 'Warehouse 1');
INSERT INTO projects (project_name, start_date, status) VALUES ('Stock Audit', '2023-12-01', 'planned');

INSERT INTO project_tasks (task_title, task_description) VALUES ('Count Stock', 'Manual stock check');
INSERT INTO project_tasks (task_title, task_description) VALUES ('Update Records', 'Update system count');
INSERT INTO project_tasks (task_title, task_description) VALUES ('Report Audit', 'Final report generation');

UPDATE projects SET priority = 2 WHERE project_name = 'Stock Audit';
UPDATE users SET is_active = FALSE WHERE username = 'temp_user';
UPDATE departments SET location = 'Warehouse 2' WHERE dept_name = 'Logistics';

INSERT INTO project_members (project_id, user_id, role) VALUES (3, 4, 'Support');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 1, 'Manager');

-- Additional complexity via dummy rows for volume
INSERT INTO project_tasks (task_title, task_description) VALUES ('Cleanup', 'Remove old files');
INSERT INTO project_tasks (task_title, task_description) VALUES ('Logs', 'Rotate logs');
INSERT INTO project_tasks (task_title, task_description) VALUES ('Backup', 'Full DB dump');
INSERT INTO project_tasks (task_title, task_description) VALUES ('Test', 'Run regression');
INSERT INTO project_tasks (task_title, task_description) VALUES ('Patch', 'Apply security hotfix');
INSERT INTO project_tasks (task_title, task_description) VALUES ('Documentation', 'Update Wiki');