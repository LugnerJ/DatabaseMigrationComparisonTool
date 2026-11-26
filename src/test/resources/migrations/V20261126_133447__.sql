DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation VARCHAR(10),
    changed_at TIMESTAMP,
    user_identifier VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON audit_logs TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

INSERT INTO departments (department_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, location, budget) VALUES ('Marketing', 'Building B', 200000.00);
INSERT INTO departments (department_name, location, budget) VALUES ('Finance', 'Building C', 350000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Alice', 'Smith', 'alice.s@corp.com', 1, '2020-01-15', 85000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Bob', 'Johnson', 'bob.j@corp.com', 1, '2021-03-22', 78000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', 2, '2019-11-10', 65000, 'Active');

INSERT INTO projects (project_name, start_date, end_date, status, priority) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'InProgress', 1);
INSERT INTO projects (project_name, start_date, end_date, status, priority) VALUES ('Brand Refresh', '2023-06-01', '2023-09-30', 'Planned', 2);

INSERT INTO tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Setup VPC', 'Configure VPC and subnets', 1, '2023-02-01', 40);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Migrate DB', 'Move production data to RDS', 2, '2023-03-01', 80);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (2, 'Logo Design', 'Create vector assets', 3, '2023-07-01', 20);

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'VPC setup completed', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Database migration in progress', 2);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'DBA');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Designer');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN difficulty_level INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE tasks ADD COLUMN is_critical BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE audit_logs ADD COLUMN transaction_id TEXT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE tasks ADD COLUMN category VARCHAR(30);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN fiscal_year INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_ip VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN technology_stack VARCHAR(255);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN regional_office_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE employees ADD COLUMN manager_approval_required BOOLEAN DEFAULT FALSE;