DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_profiles (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employee_profiles(emp_id),
    task_title VARCHAR(200),
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employee_profiles(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_profiles(emp_id),
    role VARCHAR(50),
    assigned_date DATE DEFAULT CURRENT_DATE
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;
INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Design', 'Building B', 250000.00);
INSERT INTO employee_profiles (dept_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 85000);
INSERT INTO employee_profiles (dept_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 92000);
INSERT INTO projects (project_name, start_date, status) VALUES ('Cloud Migration', '2023-01-01', 'in-progress');
INSERT INTO projects (project_name, start_date, status) VALUES ('UI Overhaul', '2023-03-01', 'planned');
INSERT INTO tasks (project_id, assigned_to, task_title, description) VALUES (1, 1, 'Database Schema Update', 'Perform migration of legacy tables');
INSERT INTO tasks (project_id, assigned_to, task_title, description) VALUES (1, 2, 'API Optimization', 'Refactor backend endpoints for speed');
INSERT INTO project_assignments (project_id, emp_id, role) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_assignments (project_id, emp_id, role) VALUES (1, 2, 'Senior Developer');
ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20) DEFAULT 'medium';
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial analysis completed.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Waiting for production access.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Refactoring core services.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Performance gains look promising.');
INSERT INTO employee_profiles (dept_id, first_name, last_name, email, salary, internal_rank) VALUES (2, 'Alice', 'Brown', 'alice.brown@corp.com', 78000, 1);
INSERT INTO employee_profiles (dept_id, first_name, last_name, email, salary, internal_rank) VALUES (2, 'Bob', 'White', 'bob.white@corp.com', 75000, 1);
UPDATE projects SET version_number = 'v1.0.0' WHERE project_id = 1;
UPDATE projects SET version_number = 'v0.1.0' WHERE project_id = 2;
UPDATE tasks SET severity_level = 'high' WHERE task_title LIKE 'Database%';
UPDATE tasks SET severity_level = 'low' WHERE task_title NOT LIKE 'Database%';
INSERT INTO project_assignments (project_id, emp_id, role) VALUES (2, 3, 'Lead Designer');
INSERT INTO project_assignments (project_id, emp_id, role) VALUES (2, 4, 'Junior Designer');
CREATE TABLE audit_log (log_id SERIAL PRIMARY KEY, action TEXT, log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
INSERT INTO audit_log (action) VALUES ('Migration sequence initialized');
INSERT INTO audit_log (action) VALUES ('Departments populated');
INSERT INTO audit_log (action) VALUES ('Employees populated');
INSERT INTO audit_log (action) VALUES ('Projects and Tasks assigned');
INSERT INTO audit_log (action) VALUES ('Permissions granted to users');
INSERT INTO audit_log (action) VALUES ('Metadata columns added');
INSERT INTO audit_log (action) VALUES ('Migration sequence finalized');