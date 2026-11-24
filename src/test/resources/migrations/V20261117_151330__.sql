DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS hr_admin;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(12, 2),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    manager_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255),
    description TEXT,
    due_date DATE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    hours_allocated INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_admin;
GRANT SELECT ON projects TO hr_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON employees TO project_manager;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Human Resources', 'Building B', 150000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Marketing', 'Building C', 250000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Sales', 'Building D', 300000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 'Finance', 'Building E', 200000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 1, 'John', 'Doe', 'j.doe@company.com', 95000.00, '2020-01-15', TRUE);
INSERT INTO employees VALUES (102, 1, 'Jane', 'Smith', 'j.smith@company.com', 98000.00, '2019-03-22', TRUE);
INSERT INTO employees VALUES (103, 2, 'Alice', 'Brown', 'a.brown@company.com', 75000.00, '2021-06-01', TRUE);
INSERT INTO employees VALUES (104, 3, 'Bob', 'White', 'b.white@company.com', 80000.00, '2022-02-10', TRUE);
INSERT INTO employees VALUES (105, 1, 'Charlie', 'Davis', 'c.davis@company.com', 92000.00, '2020-11-12', TRUE);

INSERT INTO projects VALUES (1, 101, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO projects VALUES (2, 102, 'Mobile App', '2023-05-01', '2024-05-01', 2, 'Planning');
INSERT INTO projects VALUES (3, 101, 'Infrastructure Upgrade', '2023-09-01', '2024-01-01', 3, 'Not Started');

INSERT INTO tasks VALUES (1001, 1, 101, 'Setup VPC', 'Configure network VPC and subnets', '2023-02-01', 20);
INSERT INTO tasks VALUES (1002, 1, 102, 'Database Migration', 'Migrate legacy data to RDS', '2023-04-01', 40);
INSERT INTO tasks VALUES (1003, 2, 105, 'Design API', 'Define endpoints for mobile app', '2023-06-01', 30);
INSERT INTO tasks VALUES (1004, 2, 105, 'Mobile UI', 'Develop login screen', '2023-07-01', 25);
INSERT INTO tasks VALUES (1005, 3, 101, 'Hardware Purchase', 'Procure new server racks', '2023-10-01', 10);

INSERT INTO task_comments VALUES (5001, 1001, 101, 'Initial network setup completed.', CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (5002, 1002, 102, 'Started schema export.', CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (5003, 1003, 105, 'API documentation is ready.', CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (5004, 1004, 105, 'UI mockup is approved.', CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (5005, 1005, 101, 'Purchase order submitted.', CURRENT_TIMESTAMP);

INSERT INTO project_assignments VALUES (1, 1, 101, 'Lead Engineer', 160);
INSERT INTO project_assignments VALUES (2, 1, 102, 'Database Engineer', 120);
INSERT INTO project_assignments VALUES (3, 2, 105, 'Backend Developer', 200);
INSERT INTO project_assignments VALUES (4, 3, 101, 'Project Lead', 40);
INSERT INTO project_assignments VALUES (5, 2, 102, 'Architect', 80);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);