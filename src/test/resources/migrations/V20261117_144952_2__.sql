DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_status_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority SMALLINT DEFAULT 1
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(500),
    description TEXT,
    due_date DATE,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_status_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    old_status VARCHAR(50),
    new_status VARCHAR(50),
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON tasks TO reporting_user;
GRANT SELECT ON task_comments TO reporting_user;
GRANT SELECT ON task_status_history TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
INSERT INTO departments (name, budget) VALUES ('Engineering', 5000000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 2000000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 500000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice.smith@example.com', '2020-01-15', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Bob', 'Johnson', 'bob.johnson@example.com', '2021-03-22', 88000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Charlie', 'Brown', 'charlie.brown@example.com', '2019-11-05', 75000);
INSERT INTO projects (department_id, project_name, start_date, end_date, priority) VALUES (1, 'System Migration', '2024-01-01', '2024-12-31', 3);
INSERT INTO projects (department_id, project_name, start_date, end_date, priority) VALUES (2, 'Brand Campaign', '2024-02-01', '2024-06-01', 2);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, estimated_hours) VALUES (1, 1, 'Database Schema Setup', 'Define tables and indexes', '2024-02-15', 40);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, estimated_hours) VALUES (1, 2, 'Migration Scripting', 'Write ETL procedures', '2024-03-01', 80);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, estimated_hours) VALUES (2, 3, 'Market Research', 'Analyze target demographic', '2024-03-15', 60);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Schema is ready for review');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Looks good, proceeding with implementation');
INSERT INTO task_status_history (task_id, old_status, new_status) VALUES (1, 'Draft', 'In Progress');
INSERT INTO task_status_history (task_id, old_status, new_status) VALUES (1, 'In Progress', 'Completed');
INSERT INTO task_status_history (task_id, old_status, new_status) VALUES (2, 'Draft', 'In Progress');
INSERT INTO task_status_history (task_id, old_status, new_status) VALUES (3, 'Draft', 'Pending Approval');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Data Engineer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Marketing Coordinator');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'Active';
ALTER TABLE tasks ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER DEFAULT 0;
ALTER TABLE task_status_history ADD COLUMN updated_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE employees RENAME COLUMN email TO contact_email;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE tasks RENAME COLUMN title TO task_name;
ALTER TABLE task_comments RENAME COLUMN comment_text TO body;
ALTER TABLE project_assignments RENAME COLUMN role_description TO role_title;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN body SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role_title SET NOT NULL;
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE task_status_history ADD COLUMN duration_minutes INTEGER;
ALTER TABLE project_assignments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE task_status_history ADD COLUMN remarks TEXT;
ALTER TABLE project_assignments ADD COLUMN assigned_by INTEGER;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN hire_season VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(10);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_status_history ADD COLUMN is_automatic BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN head_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(20);
ALTER TABLE tasks ADD COLUMN label_tag VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE task_status_history ADD COLUMN system_log_id VARCHAR(50)