DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50),
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    description TEXT,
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

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 400000.00, 'Building D');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 95000, 'Senior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Bob', 'Johnson', 'bob@company.com', '2021-03-15', 85000, 'Software Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Charlie', 'Davis', 'charlie@company.com', '2019-07-22', 75000, 'HR Specialist');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (3, 'Diana', 'Evans', 'diana@company.com', '2022-05-01', 80000, 'Marketing Manager');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (4, 'Edward', 'Frank', 'edward@company.com', '2018-11-12', 105000, 'Accountant');

INSERT INTO projects (name, start_date, end_date, priority, status, description) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'Active', 'Migrate all servers to AWS');
INSERT INTO projects (name, start_date, end_date, priority, status, description) VALUES ('Database Upgrade', '2023-02-01', '2023-06-01', 2, 'Pending', 'Upgrade PostgreSQL to 16');
INSERT INTO projects (name, start_date, end_date, priority, status, description) VALUES ('Employee Portal', '2023-03-01', '2023-09-01', 3, 'In Progress', 'Build a new employee portal');

INSERT INTO tasks (project_id, assigned_to, title, description, due_date, is_completed) VALUES (1, 1, 'Setup VPC', 'Configure network settings', '2023-02-01', TRUE);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, is_completed) VALUES (1, 2, 'IAM Roles', 'Configure roles and permissions', '2023-02-15', FALSE);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, is_completed) VALUES (2, 2, 'Backup Data', 'Perform full DB backup', '2023-03-01', FALSE);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'VPC configured successfully');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Working on IAM roles, pending review');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'DevOps Engineer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 2, 'Database Administrator');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE tasks ADD COLUMN severity_level INTEGER;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN estimation_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE employees ADD COLUMN entry_level BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_project BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN priority_order INTEGER;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE tasks ADD COLUMN effort_category VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN access_level INTEGER;
ALTER TABLE departments ADD COLUMN audit_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN sector VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN validation_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN capacity_percentage INTEGER;
ALTER TABLE employees ADD COLUMN current_shift VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN approval_date TIMESTAMP;