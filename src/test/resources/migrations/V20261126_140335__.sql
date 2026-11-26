DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP USER IF EXISTS dev_user_01;
CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER dev_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO dev_user_01;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    priority INTEGER,
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    body TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(50),
    performed_by VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON audit_logs TO analyst_role;
GRANT SELECT ON departments TO analyst_role;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN salary_grade INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN remote_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_value INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN completion_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN visible_to_client BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN capacity_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN end_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN hourly_rate INTEGER;
INSERT INTO departments (name, budget, location_code) VALUES ('Engineering', 500000, 101);
INSERT INTO departments (name, budget, location_code) VALUES ('Marketing', 200000, 102);
INSERT INTO departments (name, budget, location_code) VALUES ('Human Resources', 150000, 103);
INSERT INTO departments (name, budget, location_code) VALUES ('Finance', 300000, 104);
INSERT INTO departments (name, budget, location_code) VALUES ('Operations', 400000, 105);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('John', 'Doe', 'jdoe@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Alice', 'Brown', 'abrown@corp.com', 2);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Bob', 'White', 'bwhite@corp.com', 3);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Charlie', 'Black', 'cblack@corp.com', 4);
INSERT INTO projects (title, description, budget_allocated) VALUES ('Migration Alpha', 'Legacy system move', 50000);
INSERT INTO projects (title, description, budget_allocated) VALUES ('Web Redesign', 'Update user portal', 75000);
INSERT INTO projects (title, description, budget_allocated) VALUES ('Mobile App', 'Customer facing app', 120000);
INSERT INTO projects (title, description, budget_allocated) VALUES ('Data Warehouse', 'Analytics layer', 200000);
INSERT INTO projects (title, description, budget_allocated) VALUES ('Security Audit', 'Penetration testing', 30000);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Schema Creation', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Data Migration', 2);
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'UI Components', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'Backend Auth', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (3, 'Push Notifications', 3);
INSERT INTO task_comments (task_id, author_id, body) VALUES (1, 1, 'Starting schema work.');
INSERT INTO task_comments (task_id, author_id, body) VALUES (1, 2, 'Ensure indexes are defined.');
INSERT INTO task_comments (task_id, author_id, body) VALUES (2, 1, 'Reviewing constraints.');
INSERT INTO task_comments (task_id, author_id, body) VALUES (3, 3, 'Design needs final approval.');
INSERT INTO task_comments (task_id, author_id, body) VALUES (5, 2, 'Testing on production ready.');
INSERT INTO audit_logs (table_name, operation, performed_by) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation, performed_by) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation, performed_by) VALUES ('tasks', 'UPDATE', 'jdoe');
INSERT INTO audit_logs (table_name, operation, performed_by) VALUES ('task_comments', 'INSERT', 'jsmith');
INSERT INTO audit_logs (table_name, operation, performed_by) VALUES ('project_assignments', 'INSERT', 'admin');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (2, 1, 'Developer');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (3, 2, 'UI Designer');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (4, 3, 'QA Tester');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (5, 4, 'Analyst');