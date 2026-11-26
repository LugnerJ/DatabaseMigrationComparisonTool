DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    commented_by INTEGER REFERENCES employees(employee_id),
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON employees TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON tasks TO auditor_user;
GRANT SELECT ON task_comments TO auditor_user;
GRANT SELECT ON project_assignments TO auditor_user;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary) VALUES (101, 1, 'John', 'Doe', 'john.doe@corp.com', 85000.00);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary) VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@corp.com', 92000.00);
INSERT INTO projects (project_id, name, status) VALUES (501, 'Cloud Migration', 'In Progress');
INSERT INTO tasks (task_id, project_id, title, assigned_to) VALUES (1001, 501, 'Setup Kubernetes', 101);
INSERT INTO task_comments (comment_id, task_id, comment_text, commented_by) VALUES (5001, 1001, 'Initial setup started', 101);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (9001, 501, 102, 'Lead Architect');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);

INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'HR', 'Building C', 100000.00);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary) VALUES (103, 3, 'Alice', 'Brown', 'alice.b@corp.com', 60000.00);
INSERT INTO projects (project_id, name, status) VALUES (502, 'HR Portal Update', 'Planning');
INSERT INTO tasks (task_id, project_id, title, assigned_to) VALUES (1002, 502, 'Define requirements', 103);
INSERT INTO task_comments (comment_id, task_id, comment_text, commented_by) VALUES (5002, 1002, 'Waiting for sign-off', 103);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (9002, 502, 103, 'Project Coordinator');

ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(6, 2);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(50);

INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary) VALUES (104, 2, 'Bob', 'Wilson', 'bob.w@corp.com', 55000.00);
INSERT INTO projects (project_id, name, status) VALUES (503, 'Market Research', 'Completed');
INSERT INTO tasks (task_id, project_id, title, assigned_to) VALUES (1003, 503, 'Analyze competitors', 104);
INSERT INTO task_comments (comment_id, task_id, comment_text, commented_by) VALUES (5003, 1003, 'Competitive analysis finished', 104);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (9003, 503, 104, 'Data Analyst');

ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN actual_hours NUMERIC(6, 2);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary) VALUES (105, 1, 'Charlie', 'Davis', 'charlie.d@corp.com', 75000.00);
INSERT INTO projects (project_id, name, status) VALUES (504, 'Legacy Support', 'Active');
INSERT INTO tasks (task_id, project_id, title, assigned_to) VALUES (1004, 504, 'Patch vulnerabilities', 105);
INSERT INTO task_comments (comment_id, task_id, comment_text, commented_by) VALUES (5004, 1004, 'Patches applied', 105);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (9004, 504, 105, 'Security Engineer');

ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);