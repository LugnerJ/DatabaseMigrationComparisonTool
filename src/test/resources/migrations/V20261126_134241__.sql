DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name TEXT
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    hire_date DATE,
    status TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority INTEGER
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES employees(employee_id),
    title TEXT NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_attachments (
    attachment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    file_path TEXT,
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name TEXT,
    action_type TEXT,
    performed_by TEXT,
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    previous_value TEXT,
    new_value TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level TEXT;
ALTER TABLE departments ADD COLUMN office_location TEXT;
INSERT INTO departments (name, budget, manager_name, office_location) VALUES ('Engineering', 500000.00, 'Alice Smith', 'Building A');
INSERT INTO departments (name, budget, manager_name, office_location) VALUES ('Marketing', 250000.00, 'Bob Jones', 'Building B');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status, phone_number) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000, 'Active', '555-0101');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status, phone_number) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000, 'Active', '555-0102');
INSERT INTO projects (title, description, department_id, priority, progress_percentage) VALUES ('Migration Alpha', 'Database cloud migration', 1, 1, 10);
INSERT INTO projects (title, description, department_id, priority, progress_percentage) VALUES ('Market Campaign', 'Launch Q3 marketing', 2, 2, 0);
INSERT INTO tasks (project_id, assignee_id, title, details, severity_level, is_completed) VALUES (1, 1, 'Backup old DB', 'Create full schema dump', 'High', FALSE);
INSERT INTO tasks (project_id, assignee_id, title, details, severity_level, is_completed) VALUES (1, 2, 'Setup Staging', 'Configure new instances', 'Medium', FALSE);
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'DevOps Lead');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Started migration process.');
INSERT INTO task_attachments (task_id, file_path) VALUES (1, '/files/backup_script.sql');
INSERT INTO departments (name, budget, manager_name, office_location) VALUES ('HR', 100000.00, 'Charlie Brown', 'Building C');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status, phone_number) VALUES ('Eve', 'Williams', 'eve.w@corp.com', 3, 70000, 'Active', '555-0103');
UPDATE projects SET progress_percentage = 20 WHERE project_id = 1;
UPDATE tasks SET is_completed = TRUE WHERE task_id = 1;
UPDATE employees SET salary = 90000 WHERE employee_id = 1;
INSERT INTO audit_logs (table_name, action_type, performed_by, new_value) VALUES ('tasks', 'UPDATE', 'admin', 'completed');
INSERT INTO audit_logs (table_name, action_type, performed_by, new_value) VALUES ('employees', 'UPDATE', 'admin', 'salary: 90000');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Task 1 finalized.');
INSERT INTO task_attachments (task_id, file_path) VALUES (2, '/files/server_config.yaml');
INSERT INTO projects (title, description, department_id, priority, progress_percentage) VALUES ('Internal Portal', 'Internal employee portal refresh', 1, 3, 5);
INSERT INTO tasks (project_id, assignee_id, title, details, severity_level, is_completed) VALUES (3, 1, 'Draft requirements', 'Gather feedback from teams', 'Low', FALSE);
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 1, 'Kick-off meeting scheduled.');
INSERT INTO departments (name, budget, manager_name, office_location) VALUES ('Legal', 150000.00, 'Diana Prince', 'Building D');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status, phone_number) VALUES ('Frank', 'Castle', 'frank.c@corp.com', 4, 110000, 'Active', '555-0104');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 1, 'Product Manager');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('departments', 'INSERT', 'system');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('employees', 'INSERT', 'system');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('projects', 'INSERT', 'system');
INSERT INTO tasks (project_id, assignee_id, title, details, severity_level, is_completed) VALUES (2, 2, 'Ad Creative', 'Design marketing banners', 'Medium', FALSE);
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Waiting for marketing brief.');
INSERT INTO task_attachments (task_id, file_path) VALUES (3, '/files/portal_requirements.docx');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 2, 'Designer');
UPDATE departments SET budget = 550000.00 WHERE name = 'Engineering';
INSERT INTO audit_logs (table_name, action_type, performed_by, new_value) VALUES ('departments', 'UPDATE', 'manager_user', 'budget increase');
INSERT INTO tasks (project_id, assignee_id, title, details, severity_level, is_completed) VALUES (3, 2, 'Database Schema', 'Define new data structures', 'High', FALSE);
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 2, 'Reviewing requirements.');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 2, 'Database Specialist');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('tasks', 'INSERT', 'manager_user');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('tasks', 'INSERT', 'manager_user');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('projects', 'INSERT', 'manager_user');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('task_comments', 'INSERT', 'analyst_user');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('task_comments', 'INSERT', 'analyst_user');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('task_attachments', 'INSERT', 'analyst_user');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('project_assignments', 'INSERT', 'analyst_user');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('tasks', 'UPDATE', 'manager_user');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('tasks', 'UPDATE', 'manager_user');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('employees', 'UPDATE', 'manager_user');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('departments', 'UPDATE', 'manager_user');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('task_comments', 'INSERT', 'manager_user');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('task_attachments', 'INSERT', 'manager_user');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('project_assignments', 'INSERT', 'manager_user');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('tasks', 'INSERT', 'analyst_user');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('tasks', 'INSERT', 'analyst_user');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('projects', 'INSERT', 'analyst_user');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('task_comments', 'INSERT', 'analyst_user');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('task_comments', 'INSERT', 'analyst_user');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('task_attachments', 'INSERT', 'analyst_user');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('project_assignments', 'INSERT', 'analyst_user');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('tasks', 'UPDATE', 'analyst_user');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('tasks', 'UPDATE', 'analyst_user');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('employees', 'UPDATE', 'analyst_user');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('departments', 'UPDATE', 'analyst_user');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('task_comments', 'INSERT', 'analyst_user');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('task_attachments', 'INSERT', 'analyst_user');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('project_assignments', 'INSERT', 'analyst_user')