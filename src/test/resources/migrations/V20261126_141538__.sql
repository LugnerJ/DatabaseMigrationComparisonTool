DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS alice;
DROP ROLE IF EXISTS bob;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    content TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;

CREATE USER alice WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT employee_role TO alice;
GRANT manager_role TO bob;

GRANT SELECT, INSERT, UPDATE ON departments TO employee_role;
GRANT SELECT, INSERT, UPDATE ON employees TO employee_role;
GRANT SELECT, INSERT, UPDATE ON projects TO employee_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO employee_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO employee_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO employee_role;

GRANT ALL PRIVILEGES ON departments TO manager_role;
GRANT ALL PRIVILEGES ON employees TO manager_role;
GRANT ALL PRIVILEGES ON projects TO manager_role;
GRANT ALL PRIVILEGES ON tasks TO manager_role;
GRANT ALL PRIVILEGES ON task_comments TO manager_role;
GRANT ALL PRIVILEGES ON project_assignments TO manager_role;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Human Resources', 'London', 200000);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'Marketing', 'Tokyo', 350000);
INSERT INTO departments (department_id, name, location, budget) VALUES (4, 'Sales', 'Berlin', 400000);
INSERT INTO departments (department_id, name, location, budget) VALUES (5, 'Support', 'Paris', 150000);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, 85000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, 92000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (103, 'Robert', 'Brown', 'robert.brown@corp.com', 2, 70000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (104, 'Emily', 'Davis', 'emily.davis@corp.com', 3, 75000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (105, 'Michael', 'Wilson', 'michael.wilson@corp.com', 4, 80000);

INSERT INTO projects (project_id, title, start_date, end_date, status, department_id) VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO projects (project_id, title, start_date, end_date, status, department_id) VALUES (502, 'HR Automation', '2023-02-01', '2023-06-01', 'Completed', 2);
INSERT INTO projects (project_id, title, start_date, end_date, status, department_id) VALUES (503, 'Q3 Campaign', '2023-07-01', '2023-09-30', 'Planned', 3);
INSERT INTO projects (project_id, title, start_date, end_date, status, department_id) VALUES (504, 'Global Sales Expansion', '2023-08-01', '2024-02-01', 'Active', 4);
INSERT INTO projects (project_id, title, start_date, end_date, status, department_id) VALUES (505, 'Support Portal Redesign', '2023-09-01', '2023-12-01', 'Active', 5);

INSERT INTO tasks (task_id, project_id, title, description, priority, estimated_hours) VALUES (1001, 501, 'Setup Database', 'Configure PostgreSQL cluster', 3, 40);
INSERT INTO tasks (task_id, project_id, title, description, priority, estimated_hours) VALUES (1002, 501, 'Migrate Data', 'Move data from legacy system', 3, 120);
INSERT INTO tasks (task_id, project_id, title, description, priority, estimated_hours) VALUES (1003, 502, 'Update Payroll Policy', 'Update tax calculation logic', 2, 20);
INSERT INTO tasks (task_id, project_id, title, description, priority, estimated_hours) VALUES (1004, 503, 'Content Creation', 'Write social media posts', 1, 60);
INSERT INTO tasks (task_id, project_id, title, description, priority, estimated_hours) VALUES (1005, 505, 'Fix Ticket View', 'Optimize SQL queries for view', 2, 30);

INSERT INTO task_comments (comment_id, task_id, employee_id, content) VALUES (1, 1001, 101, 'Database initialized successfully.');
INSERT INTO task_comments (comment_id, task_id, employee_id, content) VALUES (2, 1001, 102, 'Verified settings.');
INSERT INTO task_comments (comment_id, task_id, employee_id, content) VALUES (3, 1002, 101, 'Migration in progress.');
INSERT INTO task_comments (comment_id, task_id, employee_id, content) VALUES (4, 1003, 103, 'Waiting for HR approval.');
INSERT INTO task_comments (comment_id, task_id, employee_id, content) VALUES (5, 1005, 101, 'Fix implemented.');

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (1, 501, 101, 'Lead Developer');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (2, 501, 102, 'Database Admin');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (3, 502, 103, 'Project Coordinator');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (4, 503, 104, 'Content Specialist');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (5, 505, 101, 'Backend Engineer');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN status VARCHAR(15);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN assignee_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'New';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE task_comments ALTER COLUMN is_read SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN role SET DEFAULT 'Staff';
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Remote';
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;