DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    lead_emp_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255),
    priority INTEGER,
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(150);
ALTER TABLE projects ADD COLUMN project_scope TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours REAL;
ALTER TABLE tasks ADD COLUMN actual_hours REAL;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN is_primary_role BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 200000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Building C', 100000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Finance', 'Building A', 300000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-06-10', 70000);
INSERT INTO projects (project_id, project_name, start_date, end_date, lead_emp_id, status) VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, lead_emp_id, status) VALUES (502, 'Brand Refresh', '2023-02-01', '2023-08-01', 103, 'On-Hold');
INSERT INTO tasks (task_id, project_id, assigned_to, title, priority) VALUES (1001, 501, 102, 'Setup Infrastructure', 1);
INSERT INTO tasks (task_id, project_id, assigned_to, title, priority) VALUES (1002, 501, 101, 'Security Review', 1);
INSERT INTO tasks (task_id, project_id, assigned_to, title, priority) VALUES (1003, 502, 103, 'Design Concepts', 2);
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (9001, 1001, 'Infrastructure setup in progress', 102);
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (9002, 1002, 'Security review completed', 101);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role) VALUES (2001, 501, 101, 'Lead');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role) VALUES (2002, 501, 102, 'Developer');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role) VALUES (2003, 502, 103, 'Lead');
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Legal', 'Building C', 150000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (6, 'Sales', 'Building B', 400000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (7, 'Research', 'Building A', 600000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (104, 'David', 'Miller', 'david@company.com', 4, '2022-01-10', 90000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (105, 'Eve', 'Davis', 'eve@company.com', 6, '2021-11-20', 75000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (106, 'Frank', 'Wilson', 'frank@company.com', 7, '2020-05-15', 105000);
INSERT INTO projects (project_id, project_name, start_date, end_date, lead_emp_id, status) VALUES (503, 'Q4 Financial Audit', '2023-09-01', '2023-12-01', 104, 'Planned');
INSERT INTO projects (project_id, project_name, start_date, end_date, lead_emp_id, status) VALUES (504, 'Market Expansion', '2023-10-01', '2024-03-01', 105, 'Planned');
INSERT INTO tasks (task_id, project_id, assigned_to, title, priority) VALUES (1004, 503, 104, 'Audit Logs Prep', 2);
INSERT INTO tasks (task_id, project_id, assigned_to, title, priority) VALUES (1005, 504, 105, 'Customer Segmentation', 3);
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (9003, 1004, 'Waiting for financial docs', 104);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role) VALUES (2004, 503, 104, 'Lead');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role) VALUES (2005, 504, 105, 'Lead');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role) VALUES (2006, 503, 106, 'Consultant');
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (8, 'IT Operations', 'Building B', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (107, 'Grace', 'Moore', 'grace@company.com', 8, '2023-02-01', 82000);
INSERT INTO projects (project_id, project_name, start_date, end_date, lead_emp_id, status) VALUES (505, 'Server Upgrade', '2023-11-01', '2023-12-15', 107, 'InProgress');
INSERT INTO tasks (task_id, project_id, assigned_to, title, priority) VALUES (1006, 505, 107, 'Hardware procurement', 1);
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (9004, 1006, 'Quotes received', 107);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role) VALUES (2007, 505, 107, 'Lead');