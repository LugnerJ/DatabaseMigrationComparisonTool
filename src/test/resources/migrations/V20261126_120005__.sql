DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location_code INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    salary NUMERIC(12, 2),
    hire_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    status VARCHAR(20),
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    hours_allocated INTEGER
);

CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO report_user;
GRANT SELECT ON employees TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT ON tasks TO report_user;
GRANT SELECT ON task_comments TO report_user;
GRANT SELECT ON project_assignments TO report_user;

GRANT SELECT, INSERT, UPDATE ON tasks TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON task_comments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;

INSERT INTO departments (department_name, budget, location_code) VALUES ('Engineering', 500000.00, 101);
INSERT INTO departments (department_name, budget, location_code) VALUES ('Marketing', 250000.00, 102);
INSERT INTO departments (department_name, budget, location_code) VALUES ('Sales', 300000.00, 103);
INSERT INTO departments (department_name, budget, location_code) VALUES ('HR', 150000.00, 104);
INSERT INTO departments (department_name, budget, location_code) VALUES ('Finance', 200000.00, 105);

INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000.00, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000.00, '2019-03-22');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, 70000.00, '2021-06-10');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Bob', 'Wilson', 'bob.wilson@corp.com', 3, 75000.00, '2018-11-05');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Charlie', 'Davis', 'charlie.davis@corp.com', 4, 60000.00, '2022-02-01');

INSERT INTO projects (project_name, start_date, end_date, manager_id) VALUES ('Alpha Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (project_name, start_date, end_date, manager_id) VALUES ('Beta Release', '2023-06-01', '2024-06-01', 2);
INSERT INTO projects (project_name, start_date, end_date, manager_id) VALUES ('Gamma Expansion', '2023-09-01', '2024-09-01', 4);

INSERT INTO tasks (project_id, assigned_to, title, status, priority, deadline) VALUES (1, 1, 'Database Schema Design', 'Completed', 1, '2023-02-01 17:00:00');
INSERT INTO tasks (project_id, assigned_to, title, status, priority, deadline) VALUES (1, 2, 'API Implementation', 'In Progress', 1, '2023-03-01 17:00:00');
INSERT INTO tasks (project_id, assigned_to, title, status, priority, deadline) VALUES (2, 2, 'UI Components', 'Pending', 2, '2023-08-15 17:00:00');
INSERT INTO tasks (project_id, assigned_to, title, status, priority, deadline) VALUES (3, 4, 'Sales Funnel Audit', 'In Progress', 3, '2023-11-01 17:00:00');

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Schema looks solid, proceeded with indexing.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Working on authentication layer.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 4, 'Initial audit completed, finding issues with lead attribution.');

INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (1, 1, 'Lead Architect', 400);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (1, 2, 'Developer', 350);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (2, 2, 'Lead Developer', 500);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (3, 4, 'Project Lead', 200);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_number VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN utilization_rate NUMERIC(5,2);
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);