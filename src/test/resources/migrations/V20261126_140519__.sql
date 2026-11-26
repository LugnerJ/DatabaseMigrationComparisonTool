DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    budget_allocated INTEGER
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50)
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_date DATE
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments, employees, projects, tasks, task_comments, project_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects, tasks TO manager_role;
GRANT SELECT ON departments, employees, project_assignments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks, task_comments TO developer_role;
GRANT SELECT ON projects, project_assignments TO developer_role;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 250000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 300000.00, 'Building C');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 95000, 'active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-15', 85000, 'active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-07-20', 70000, 'active');
INSERT INTO projects (department_id, title, start_date, end_date, priority, budget_allocated) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 150000);
INSERT INTO projects (department_id, title, start_date, end_date, priority, budget_allocated) VALUES (1, 'API Refactoring', '2023-02-01', '2023-06-01', 2, 50000);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, status) VALUES (1, 1, 'Setup AWS', 'Configure VPC and EC2', '2023-03-01', 'in-progress');
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, status) VALUES (1, 2, 'Database Migration', 'Migrate RDS instance', '2023-04-01', 'pending');
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, status) VALUES (2, 2, 'Write Docs', 'Document API endpoints', '2023-05-01', 'pending');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'Initial infrastructure set up.');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 2, 'Reviewing security groups.');
INSERT INTO project_assignments (project_id, employee_id, role, assigned_date) VALUES (1, 1, 'Lead Architect', '2023-01-01');
INSERT INTO project_assignments (project_id, employee_id, role, assigned_date) VALUES (1, 2, 'Senior Developer', '2023-01-01');
INSERT INTO project_assignments (project_id, employee_id, role, assigned_date) VALUES (2, 2, 'Senior Developer', '2023-02-01');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 200000.00, 'Building E');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 400000.00, 'Building F');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (4, 'David', 'Miller', 'david@company.com', '2022-05-10', 65000, 'active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (5, 'Eve', 'Davis', 'eve@company.com', '2021-11-20', 80000, 'active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (6, 'Frank', 'Wilson', 'frank@company.com', '2020-09-05', 90000, 'active');
UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE projects SET status = 'active' WHERE id = 1;
UPDATE projects SET status = 'planned' WHERE id = 2;
UPDATE tasks SET complexity_score = 5 WHERE id = 1;
UPDATE tasks SET complexity_score = 8 WHERE id = 2;
UPDATE tasks SET complexity_score = 3 WHERE id = 3;
INSERT INTO projects (department_id, title, start_date, end_date, priority, budget_allocated, status) VALUES (2, 'Marketing Campaign', '2023-06-01', '2023-09-01', 3, 75000, 'planned');
INSERT INTO projects (department_id, title, start_date, end_date, priority, budget_allocated, status) VALUES (6, 'Facility Upgrade', '2023-07-01', '2023-10-01', 2, 120000, 'active');
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, status, complexity_score) VALUES (3, 3, 'Create Ads', 'Social media ad designs', '2023-06-15', 'planned', 4);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, status, complexity_score) VALUES (4, 6, 'Vendor Quotes', 'Request HVAC quotes', '2023-07-15', 'active', 6);
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (2, 2, 'Database migration scheduled for weekend.');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (3, 3, 'Drafting initial creative.');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (4, 6, 'Vendor selection in progress.');
UPDATE departments SET manager_name = 'Sarah Jenkins' WHERE id = 1;
UPDATE departments SET manager_name = 'Mark Thompson' WHERE id = 2;
UPDATE departments SET manager_name = 'Linda White' WHERE id = 3;
UPDATE departments SET manager_name = 'Robert Brown' WHERE id = 4;
UPDATE departments SET manager_name = 'Susan Lee' WHERE id = 5;
UPDATE departments SET manager_name = 'James Wilson' WHERE id = 6;
INSERT INTO project_assignments (project_id, employee_id, role, assigned_date, is_active) VALUES (3, 3, 'Marketing Lead', '2023-06-01', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role, assigned_date, is_active) VALUES (4, 6, 'Project Manager', '2023-07-01', TRUE);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status, phone_number) VALUES (1, 'Grace', 'Hopper', 'grace@company.com', '2023-01-01', 120000, 'active', '555-9999');
INSERT INTO projects (department_id, title, start_date, end_date, priority, budget_allocated, status) VALUES (1, 'Internal Tooling', '2023-08-01', '2023-12-01', 3, 40000, 'planned');
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, status, complexity_score) VALUES (5, 7, 'CI/CD Setup', 'Automate builds', '2023-09-01', 'planned', 7);
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (5, 7, 'Planning CI pipeline architecture.');
INSERT INTO project_assignments (project_id, employee_id, role, assigned_date, is_active) VALUES (5, 7, 'DevOps Engineer', '2023-08-01', TRUE);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
UPDATE departments SET contact_email = 'eng@company.com' WHERE id = 1;
UPDATE departments SET contact_email = 'sales@company.com' WHERE id = 2;
UPDATE departments SET contact_email = 'marketing@company.com' WHERE id = 3;
UPDATE departments SET contact_email = 'hr@company.com' WHERE id = 4;
UPDATE departments SET contact_email = 'finance@company.com' WHERE id = 5;
UPDATE departments SET contact_email = 'ops@company.com' WHERE id = 6;