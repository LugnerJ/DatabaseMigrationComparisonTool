DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_code INTEGER,
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary_grade INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    managed_by INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_by INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    allocation_percentage INTEGER
);
CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO analyst_user;
GRANT manager_role TO analyst_user;
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (1, 'Engineering', 101, 500000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (2, 'Marketing', 102, 250000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (3, 'HR', 103, 100000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary_grade) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 5);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary_grade) VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 1, 4);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary_grade) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 2, 3);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, managed_by) VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, managed_by) VALUES (102, 'Social Media Campaign', '2023-06-01', '2023-09-01', 'Active', 3);
INSERT INTO tasks (task_id, project_id, assigned_to, task_description, priority, due_date) VALUES (1001, 101, 2, 'Setup Kubernetes', 1, '2023-06-30 17:00:00');
INSERT INTO tasks (task_id, project_id, assigned_to, task_description, priority, due_date) VALUES (1002, 101, 1, 'Review Architecture', 2, '2023-07-15 17:00:00');
INSERT INTO tasks (task_id, project_id, assigned_to, task_description, priority, due_date) VALUES (1003, 102, 3, 'Create Content', 1, '2023-08-01 12:00:00');
INSERT INTO task_comments (comment_id, task_id, comment_text, created_by) VALUES (5001, 1001, 'Almost finished', 2);
INSERT INTO task_comments (comment_id, task_id, comment_text, created_by) VALUES (5002, 1001, 'Need more resources', 1);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, allocation_percentage) VALUES (1, 101, 1, 'Lead', 100);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, allocation_percentage) VALUES (2, 101, 2, 'Developer', 80);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, allocation_percentage) VALUES (3, 102, 3, 'Manager', 100);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (4, 'Sales', 104, 300000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (5, 'Finance', 105, 400000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (6, 'Operations', 106, 200000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary_grade) VALUES (4, 'Diana', 'Prince', 'diana@company.com', '2022-02-10', 4, 4);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary_grade) VALUES (5, 'Edward', 'Norton', 'ed@company.com', '2021-08-15', 5, 3);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary_grade) VALUES (6, 'Fiona', 'Apple', 'fiona@company.com', '2020-05-20', 6, 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, managed_by) VALUES (103, 'Q4 Sales', '2023-10-01', '2023-12-31', 'Planned', 4);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, managed_by) VALUES (104, 'Audit 2023', '2023-11-01', '2024-01-31', 'Planning', 5);
INSERT INTO tasks (task_id, project_id, assigned_to, task_description, priority, due_date) VALUES (1004, 103, 4, 'Target analysis', 1, '2023-10-15 17:00:00');
INSERT INTO tasks (task_id, project_id, assigned_to, task_description, priority, due_date) VALUES (1005, 104, 5, 'Doc review', 2, '2023-11-15 17:00:00');
INSERT INTO task_comments (comment_id, task_id, comment_text, created_by) VALUES (5003, 1004, 'Data ready', 4);
INSERT INTO task_comments (comment_id, task_id, comment_text, created_by) VALUES (5004, 1005, 'Starting review', 5);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, allocation_percentage) VALUES (4, 103, 4, 'Lead', 100);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, allocation_percentage) VALUES (5, 104, 5, 'Analyst', 100);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, allocation_percentage) VALUES (6, 103, 6, 'Support', 50);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (7, 'R&D', 107, 750000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (8, 'Support', 108, 150000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary_grade) VALUES (7, 'George', 'Lucas', 'george@company.com', '2018-04-12', 7, 6);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary_grade) VALUES (8, 'Hannah', 'Abbott', 'hannah@company.com', '2023-01-05', 8, 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, managed_by) VALUES (105, 'Innovation Lab', '2023-01-01', '2024-12-31', 'Ongoing', 7);
INSERT INTO tasks (task_id, project_id, assigned_to, task_description, priority, due_date) VALUES (1006, 105, 7, 'Prototype v1', 1, '2023-12-01 17:00:00');
INSERT INTO task_comments (comment_id, task_id, comment_text, created_by) VALUES (5005, 1006, 'Testing ongoing', 7);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, allocation_percentage) VALUES (7, 105, 7, 'Lead', 100);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, allocation_percentage) VALUES (8, 105, 8, 'Assistant', 100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role_name SET NOT NULL;
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN passport_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(18, 2);
ALTER TABLE tasks ADD COLUMN audit_log_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN currency_code CHAR(3);
ALTER TABLE tasks ADD COLUMN recurrence_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(100)