DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);
CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    dept_id INTEGER REFERENCES departments(dept_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    title VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_by INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation_type VARCHAR(10),
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    assigned_date DATE DEFAULT CURRENT_DATE
);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN user_id INTEGER;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building B', 250000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 80000, 'Developer');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, 75000, 'Manager');
INSERT INTO projects (proj_name, start_date, status, dept_id) VALUES ('Website Redesign', '2023-01-01', 'Active', 1);
INSERT INTO tasks (proj_id, title, assigned_to, priority) VALUES (1, 'Design UI', 1, 1);
INSERT INTO tasks (proj_id, title, assigned_to, priority) VALUES (1, 'Develop Backend', 1, 2);
INSERT INTO project_assignments (proj_id, emp_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO audit_logs (table_name, operation_type, details) VALUES ('projects', 'INSERT', 'Created new project record');
INSERT INTO audit_logs (table_name, operation_type, details) VALUES ('tasks', 'INSERT', 'Assigned task to John Doe');
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Initial design looks promising', 1);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (2, 'Starting database schema', 1);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'Building C', 100000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Alice', 'Brown', 'alice.b@corp.com', 3, 60000, 'HR Specialist');
INSERT INTO projects (proj_name, start_date, status, dept_id) VALUES ('Benefits Review', '2023-02-01', 'Planned', 3);
INSERT INTO tasks (proj_id, title, assigned_to, priority) VALUES (2, 'Draft Policy', 3, 3);
INSERT INTO project_assignments (proj_id, emp_id, role_description) VALUES (2, 3, 'HR Coordinator');
INSERT INTO audit_logs (table_name, operation_type, details) VALUES ('employees', 'INSERT', 'Added new employee Alice Brown');
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (3, 'Reviewing insurance plans', 3);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Building D', 400000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Bob', 'White', 'bob.w@corp.com', 4, 90000, 'Sales Lead');
INSERT INTO projects (proj_name, start_date, status, dept_id) VALUES ('Q1 Strategy', '2023-03-01', 'Active', 4);
INSERT INTO tasks (proj_id, title, assigned_to, priority) VALUES (3, 'Contact Leads', 4, 1);
INSERT INTO project_assignments (proj_id, emp_id, role_description) VALUES (3, 4, 'Sales Lead');
INSERT INTO audit_logs (table_name, operation_type, details) VALUES ('departments', 'INSERT', 'Added new department Sales');
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (4, 'Follow up with potential clients', 4);
INSERT INTO departments (dept_name, location, budget) VALUES ('Finance', 'Building A', 300000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Charlie', 'Black', 'charlie.b@corp.com', 5, 85000, 'Analyst');
INSERT INTO projects (proj_name, start_date, status, dept_id) VALUES ('Tax Audit', '2023-04-01', 'Ongoing', 5);
INSERT INTO tasks (proj_id, title, assigned_to, priority) VALUES (4, 'Verify Invoices', 5, 2);
INSERT INTO project_assignments (proj_id, emp_id, role_description) VALUES (4, 5, 'Financial Analyst');
INSERT INTO audit_logs (table_name, operation_type, details) VALUES ('tasks', 'INSERT', 'Created invoice verification task');
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (5, 'Need more documentation for May invoices', 5);
INSERT INTO departments (dept_name, location, budget) VALUES ('Support', 'Building B', 200000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Dave', 'Green', 'dave.g@corp.com', 6, 50000, 'Support Specialist');
INSERT INTO projects (proj_name, start_date, status, dept_id) VALUES ('Ticketing Update', '2023-05-01', 'Active', 6);
INSERT INTO tasks (proj_id, title, assigned_to, priority) VALUES (5, 'Update FAQ', 6, 3);
INSERT INTO project_assignments (proj_id, emp_id, role_description) VALUES (5, 6, 'Support Lead');
INSERT INTO audit_logs (table_name, operation_type, details) VALUES ('projects', 'INSERT', 'Initialized ticketing system update project');
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (6, 'Adding new troubleshooting steps', 6)