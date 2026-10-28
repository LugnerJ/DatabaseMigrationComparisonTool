DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50),
    priority INTEGER
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    joined_date DATE
);
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT ON departments TO developer;
GRANT SELECT ON employees TO developer;
GRANT SELECT ON projects TO developer;
GRANT SELECT, UPDATE ON tasks TO developer;
GRANT SELECT, INSERT ON task_comments TO developer;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Design', 'Building B', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-01', 90000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-06-15', 95000);
INSERT INTO projects (project_id, project_name, start_date, manager_id, status, priority) VALUES (101, 'Migration Alpha', '2023-01-01', 1, 'Active', 1);
INSERT INTO tasks (task_id, project_id, title, description, assigned_to, due_date) VALUES (1001, 101, 'Setup DB', 'Initialize database schemas', 2, '2023-12-31 23:59:59');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (5001, 1001, 1, 'Initial setup looks good.');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role, joined_date) VALUES (1, 101, 2, 'Lead Developer', '2023-01-02');
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Building C', 150000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (3, 'Alice', 'Johnson', 'alice.j@corp.com', 3, '2019-03-20', 70000);
INSERT INTO projects (project_id, project_name, start_date, manager_id, status, priority) VALUES (102, 'Internal HR Portal', '2023-05-01', 3, 'Pending', 2);
INSERT INTO tasks (task_id, project_id, title, description, assigned_to, due_date) VALUES (1002, 102, 'Auth System', 'Create login page', 3, '2024-01-15 17:00:00');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (5002, 1002, 3, 'Waiting for requirements.');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role, joined_date) VALUES (2, 102, 3, 'Coordinator', '2023-05-01');
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Marketing', 'Building D', 300000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (4, 'Bob', 'Brown', 'bob.b@corp.com', 4, '2022-10-10', 80000);
INSERT INTO projects (project_id, project_name, start_date, manager_id, status, priority) VALUES (103, 'Q4 Campaign', '2023-09-01', 4, 'Active', 1);
INSERT INTO tasks (task_id, project_id, title, description, assigned_to, due_date) VALUES (1003, 103, 'Social Media Ads', 'Launch campaign assets', 4, '2023-11-30 12:00:00');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (5003, 1003, 4, 'Drafts submitted for review.');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role, joined_date) VALUES (3, 103, 4, 'Manager', '2023-09-01');
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Sales', 'Building E', 400000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (5, 'Charlie', 'Davis', 'charlie.d@corp.com', 5, '2021-02-14', 85000);
INSERT INTO projects (project_id, project_name, start_date, manager_id, status, priority) VALUES (104, 'Q4 Sales Growth', '2023-09-01', 5, 'Active', 1);
INSERT INTO tasks (task_id, project_id, title, description, assigned_to, due_date) VALUES (1004, 104, 'Sales Meeting', 'Prepare pitch deck', 5, '2023-10-01 09:00:00');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (5004, 1004, 5, 'Deck prepared.');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role, joined_date) VALUES (4, 104, 5, 'Lead', '2023-09-01');
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (6, 'R&D', 'Lab 1', 1000000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (6, 'Diana', 'Prince', 'diana.p@corp.com', 6, '2015-05-20', 120000);
INSERT INTO projects (project_id, project_name, start_date, manager_id, status, priority) VALUES (105, 'Quantum Research', '2023-01-01', 6, 'Active', 3);
INSERT INTO tasks (task_id, project_id, title, description, assigned_to, due_date) VALUES (1005, 105, 'Experiment 1', 'Quantum entanglement setup', 6, '2025-01-01 00:00:00');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (5005, 1005, 6, 'Running diagnostics.');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role, joined_date) VALUES (5, 105, 6, 'Researcher', '2023-01-01');