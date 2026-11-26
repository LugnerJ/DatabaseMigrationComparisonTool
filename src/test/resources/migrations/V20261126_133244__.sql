DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS reporting_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    active_status BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER,
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    estimated_hours NUMERIC(5, 1)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    allocation_percentage INTEGER
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_app_user;

GRANT SELECT ON departments TO reporting_analyst;
GRANT SELECT ON employees TO reporting_analyst;
GRANT SELECT ON projects TO reporting_analyst;
GRANT SELECT ON tasks TO reporting_analyst;
GRANT SELECT ON task_comments TO reporting_analyst;
GRANT SELECT ON project_assignments TO reporting_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'US-NY-01', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'US-CA-02', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Human Resources', 'US-TX-03', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Sales', 'US-FL-04', 300000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 'Research', 'EU-DE-05', 750000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 95000.00, TRUE);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 2, '2019-03-22', 88000.00, TRUE);
INSERT INTO employees VALUES (103, 'Robert', 'Brown', 'robert.brown@corp.com', 1, '2021-06-10', 92000.00, TRUE);
INSERT INTO employees VALUES (104, 'Emily', 'Davis', 'emily.davis@corp.com', 3, '2022-09-01', 75000.00, TRUE);
INSERT INTO employees VALUES (105, 'Michael', 'Wilson', 'michael.wilson@corp.com', 4, '2018-11-11', 82000.00, TRUE);

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2024-01-01', 101, 1, 'Active');
INSERT INTO projects VALUES (2, 'Marketing Campaign', '2023-02-01', '2023-12-01', 102, 2, 'Active');
INSERT INTO projects VALUES (3, 'HR Portal Refresh', '2023-03-01', '2023-09-01', 104, 3, 'In Progress');

INSERT INTO tasks VALUES (1001, 1, 'Database Export', 'Export legacy schema to CSV', 103, '2023-05-01 17:00:00', 10.0);
INSERT INTO tasks VALUES (1002, 1, 'API Integration', 'Setup REST endpoints', 101, '2023-06-01 17:00:00', 40.0);
INSERT INTO tasks VALUES (1003, 2, 'Ad Copy', 'Draft social media ads', 102, '2023-04-15 12:00:00', 5.0);
INSERT INTO tasks VALUES (1004, 3, 'Security Review', 'Internal audit of portal', 104, '2023-08-01 09:00:00', 12.0);

INSERT INTO task_comments VALUES (5001, 1001, 101, 'Ensure data integrity check is done.', CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (5002, 1002, 103, 'Waiting for security approval.', CURRENT_TIMESTAMP);

INSERT INTO project_assignments VALUES (9001, 1, 101, 'Lead Architect', 100);
INSERT INTO project_assignments VALUES (9002, 1, 103, 'Backend Developer', 100);
INSERT INTO project_assignments VALUES (9003, 2, 102, 'Project Lead', 100);
INSERT INTO project_assignments VALUES (9004, 3, 104, 'Admin', 50);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;