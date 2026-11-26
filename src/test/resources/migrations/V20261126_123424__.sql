DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(15, 2),
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE team_members (
    team_id SERIAL PRIMARY KEY,
    team_name VARCHAR(100) NOT NULL,
    lead_employee_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_name VARCHAR(100),
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(100),
    user_initiated VARCHAR(100)
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'San Francisco', 200000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Austin', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Chicago', 400000.00);
INSERT INTO departments (name, location, budget) VALUES ('Support', 'Remote', 150000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 88000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-06-10', 75000.00);
INSERT INTO projects (name, description, status, priority) VALUES ('Migration Alpha', 'Database cloud migration', 'in-progress', 5);
INSERT INTO projects (name, description, status, priority) VALUES ('Feature Beta', 'New user dashboard', 'planned', 3);
INSERT INTO tasks (project_id, assigned_to, title, description) VALUES (1, 1, 'Setup Cluster', 'Configure PostgreSQL cluster');
INSERT INTO tasks (project_id, assigned_to, title, description) VALUES (1, 2, 'Data Sync', 'Synchronize production data');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'Cluster initialized successfully.');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 2, 'Pending review for performance.');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Database Administrator');
INSERT INTO audit_logs (event_name, affected_table, user_initiated) VALUES ('INSERT', 'departments', 'admin');
INSERT INTO audit_logs (event_name, affected_table, user_initiated) VALUES ('INSERT', 'employees', 'admin');
INSERT INTO audit_logs (event_name, affected_table, user_initiated) VALUES ('INSERT', 'projects', 'admin');
INSERT INTO audit_logs (event_name, affected_table, user_initiated) VALUES ('INSERT', 'tasks', 'admin');
INSERT INTO audit_logs (event_name, affected_table, user_initiated) VALUES ('INSERT', 'task_comments', 'admin');
INSERT INTO audit_logs (event_name, affected_table, user_initiated) VALUES ('INSERT', 'project_assignments', 'admin');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN severity_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN transaction_id BIGINT;
INSERT INTO departments (name, location, budget, internal_code) VALUES ('R&D', 'Seattle', 1000000.00, 'RD01');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, phone_number) VALUES (1, 'Diana', 'Prince', 'diana@company.com', '2022-05-12', 105000.00, '555-0101');
UPDATE projects SET client_name = 'Global Corp' WHERE project_id = 1;
UPDATE projects SET client_name = 'Tech Solutions' WHERE project_id = 2;
UPDATE tasks SET severity_level = 1 WHERE task_id = 1;
UPDATE tasks SET severity_level = 2 WHERE task_id = 2;
INSERT INTO audit_logs (event_name, affected_table, user_initiated, transaction_id) VALUES ('UPDATE', 'projects', 'admin', 1001);
INSERT INTO audit_logs (event_name, affected_table, user_initiated, transaction_id) VALUES ('UPDATE', 'tasks', 'admin', 1002);
INSERT INTO audit_logs (event_name, affected_table, user_initiated, transaction_id) VALUES ('INSERT', 'departments', 'admin', 1003);
INSERT INTO audit_logs (event_name, affected_table, user_initiated, transaction_id) VALUES ('INSERT', 'employees', 'admin', 1004);