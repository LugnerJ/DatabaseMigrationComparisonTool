DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS auditor_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    status VARCHAR(50) DEFAULT 'active'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER DEFAULT 1
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    commenter_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_name VARCHAR(255),
    affected_table VARCHAR(100),
    changed_by VARCHAR(100),
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    is_lead BOOLEAN DEFAULT FALSE,
    allocation_percentage INTEGER DEFAULT 100
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT ON audit_logs TO auditor_user;
GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON employees TO auditor_user;
INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (full_name, email, department_id, hire_date) VALUES ('Alice Smith', 'alice@company.com', 1, '2020-01-15');
INSERT INTO employees (full_name, email, department_id, hire_date) VALUES ('Bob Jones', 'bob@company.com', 2, '2021-03-22');
INSERT INTO projects (project_name, department_id, priority_level) VALUES ('System Migration', 1, 3);
INSERT INTO projects (project_name, department_id, priority_level) VALUES ('Brand Launch', 2, 2);
INSERT INTO tasks (project_id, task_title, description, assigned_to) VALUES (1, 'Setup Servers', 'Configure cloud instances', 1);
INSERT INTO task_comments (task_id, commenter_id, content) VALUES (1, 1, 'Initial server setup started');
INSERT INTO project_assignments (project_id, employee_id, is_lead) VALUES (1, 1, TRUE);
INSERT INTO audit_logs (event_name, affected_table, changed_by) VALUES ('INSERT', 'projects', 'system_admin');
INSERT INTO audit_logs (event_name, affected_table, changed_by) VALUES ('INSERT', 'tasks', 'system_admin');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(50) DEFAULT 'planned';
ALTER TABLE tasks ADD COLUMN severity INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('Sales', 'Building C', 150000.00, 'SLS');
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('HR', 'Building D', 100000.00, 'HRM');
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('IT', 'Building A', 300000.00, 'ITD');
INSERT INTO employees (full_name, email, department_id, hire_date, phone_number) VALUES ('Charlie Brown', 'charlie@company.com', 3, '2022-05-10', '555-0101');
INSERT INTO employees (full_name, email, department_id, hire_date, phone_number) VALUES ('Diana Prince', 'diana@company.com', 1, '2019-11-01', '555-0102');
INSERT INTO projects (project_name, department_id, priority_level, status) VALUES ('Cloud Adoption', 3, 3, 'active');
INSERT INTO projects (project_name, department_id, priority_level, status) VALUES ('Network Upgrade', 3, 2, 'planned');
INSERT INTO tasks (project_id, task_title, description, assigned_to, severity) VALUES (3, 'Audit logs', 'Audit existing infrastructure', 3, 2);
INSERT INTO tasks (project_id, task_title, description, assigned_to, severity) VALUES (3, 'Patching', 'Apply security patches', 3, 3);
INSERT INTO task_comments (task_id, commenter_id, content) SELECT task_id, 3, 'Patching status updated' FROM tasks WHERE task_id = 2;
INSERT INTO audit_logs (event_name, affected_table, changed_by) VALUES ('UPDATE', 'projects', 'admin');
INSERT INTO audit_logs (event_name, affected_table, changed_by) VALUES ('UPDATE', 'employees', 'hr_manager');
INSERT INTO audit_logs (event_name, affected_table, changed_by) VALUES ('INSERT', 'departments', 'system_admin');
INSERT INTO audit_logs (event_name, affected_table, changed_by) VALUES ('INSERT', 'projects', 'project_manager_user');
INSERT INTO audit_logs (event_name, affected_table, changed_by) VALUES ('INSERT', 'tasks', 'project_manager_user');
INSERT INTO audit_logs (event_name, affected_table, changed_by) VALUES ('INSERT', 'employees', 'hr_manager');
INSERT INTO audit_logs (event_name, affected_table, changed_by) VALUES ('UPDATE', 'tasks', 'project_manager_user');
INSERT INTO audit_logs (event_name, affected_table, changed_by) VALUES ('UPDATE', 'task_comments', 'employee');
INSERT INTO audit_logs (event_name, affected_table, changed_by) VALUES ('INSERT', 'project_assignments', 'admin');
INSERT INTO audit_logs (event_name, affected_table, changed_by) VALUES ('UPDATE', 'departments', 'finance')