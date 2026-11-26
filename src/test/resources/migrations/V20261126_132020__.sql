DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    job_title VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER,
    office_phone VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    commented_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    allocation_percentage INTEGER,
    notes TEXT
);
CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT manager_role TO analyst_user;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building C', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building A', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building B', 400000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 'Lead Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, job_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 'Software Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, job_title) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-07-10', 'Marketing Specialist');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, job_title) VALUES (3, 'Diana', 'Prince', 'diana@company.com', '2018-11-05', 'Financial Analyst');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, job_title) VALUES (4, 'Eve', 'Davis', 'eve@company.com', '2022-02-28', 'HR Manager');
INSERT INTO projects (name, description, start_date, status, manager_id) VALUES ('Cloud Migration', 'Migrate servers to cloud', '2023-01-01', 'In Progress', 1);
INSERT INTO projects (name, description, start_date, status, manager_id) VALUES ('Brand Refresh', 'Update marketing assets', '2023-06-01', 'Planned', 3);
INSERT INTO projects (name, description, start_date, status, manager_id) VALUES ('Q3 Audit', 'Annual financial audit', '2023-09-01', 'Completed', 4);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Setup VPC', 'Configure network', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Data Backup', 'Ensure data integrity', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'Design Logos', 'Create new branding', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (3, 'Report Gen', 'Generate audit report', 1);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial setup completed.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Still pending firewall rules.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 4, 'Ready for final review.');
INSERT INTO audit_logs (table_name, action_type, changed_by) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by) VALUES ('projects', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by) VALUES ('projects', 'INSERT', 'admin');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN hours_per_week INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;