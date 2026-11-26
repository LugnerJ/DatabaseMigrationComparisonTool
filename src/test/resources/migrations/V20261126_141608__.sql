DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_level INTEGER
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    assigned_to INTEGER,
    title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES employees(employee_id)
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER,
    employee_id INTEGER,
    comment_text TEXT,
    created_at TIMESTAMP,
    FOREIGN KEY (task_id) REFERENCES tasks(task_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role_name VARCHAR(50),
    assigned_date DATE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);
CREATE ROLE manager_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'HR', 'Building B', 100000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 80000, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2019-05-20', 85000, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority_level) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO tasks (task_id, project_id, assigned_to, title, description, due_date, is_completed) VALUES (5001, 1, 101, 'Setup VPC', 'Configure VPC and subnets', '2023-02-01', TRUE);
INSERT INTO task_comments (comment_id, task_id, employee_id, comment_text, created_at) VALUES (10001, 5001, 102, 'Looks good', CURRENT_TIMESTAMP);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, assigned_date) VALUES (1, 1, 101, 'Lead Architect', '2023-01-01');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percent NUMERIC(5, 2);
INSERT INTO departments (department_id, name, location, budget, internal_code) VALUES (3, 'Finance', 'Building C', 250000.00, 'FIN01');
INSERT INTO departments (department_id, name, location, budget, internal_code) VALUES (4, 'Operations', 'Building D', 300000.00, 'OPS01');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, middle_name, active) VALUES (103, 'Alice', 'Brown', 'alice.b@corp.com', '2021-03-10', 75000, 2, 'Marie', TRUE);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, middle_name, active) VALUES (104, 'Bob', 'Wilson', 'bob.w@corp.com', '2022-07-22', 90000, 1, 'Lee', TRUE);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority_level, progress_percentage, owner_id, category) VALUES (2, 'AI Integration', '2023-06-01', '2024-06-01', 'Planning', 2, 10, 101, 'R&D');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority_level, progress_percentage, owner_id, category) VALUES (3, 'Mobile App', '2023-04-01', '2023-10-01', 'Active', 3, 45, 102, 'Product');
INSERT INTO tasks (task_id, project_id, assigned_to, title, description, due_date, is_completed, severity_level, estimated_hours) VALUES (5002, 2, 104, 'Research models', 'Evaluate GPT-4', '2023-07-01', FALSE, 'High', 120.50);
INSERT INTO tasks (task_id, project_id, assigned_to, title, description, due_date, is_completed, severity_level, estimated_hours) VALUES (5003, 3, 103, 'UI Design', 'Sketch wireframes', '2023-05-01', TRUE, 'Medium', 40.00);
INSERT INTO task_comments (comment_id, task_id, employee_id, comment_text, created_at, is_read) VALUES (10002, 5002, 101, 'Need more compute power', CURRENT_TIMESTAMP, FALSE);
INSERT INTO task_comments (comment_id, task_id, employee_id, comment_text, created_at, is_read) VALUES (10003, 5003, 102, 'Approved design', CURRENT_TIMESTAMP, TRUE);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, assigned_date, allocation_percent) VALUES (2, 2, 104, 'Lead Developer', '2023-06-01', 100.00);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, assigned_date, allocation_percent) VALUES (3, 3, 103, 'Designer', '2023-04-01', 50.00);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, assigned_date, allocation_percent) VALUES (4, 1, 102, 'Manager', '2023-01-01', 25.00)