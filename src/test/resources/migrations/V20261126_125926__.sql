DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS employee_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_code VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(15, 2),
    active_status BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_employee_id INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    commenter_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    allocated_hours INTEGER,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT, UPDATE(is_completed) ON tasks TO employee_user;
GRANT SELECT, INSERT ON task_comments TO employee_user;
GRANT SELECT ON project_assignments TO employee_user;

INSERT INTO departments (department_name, location, budget_code) VALUES ('Engineering', 'Building A', 'ENG-001');
INSERT INTO departments (department_name, location, budget_code) VALUES ('Human Resources', 'Building B', 'HR-001');
INSERT INTO departments (department_name, location, budget_code) VALUES ('Marketing', 'Building C', 'MKT-001');
INSERT INTO departments (department_name, location, budget_code) VALUES ('Finance', 'Building A', 'FIN-001');
INSERT INTO departments (department_name, location, budget_code) VALUES ('Support', 'Building B', 'SUP-001');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('John', 'Doe', 'jdoe@corp.com', 1, '2020-01-10', 85000.00, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 1, '2021-03-15', 92000.00, 'Lead Architect');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Alice', 'Brown', 'abrown@corp.com', 2, '2019-05-20', 60000.00, 'HR Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Bob', 'Wilson', 'bwilson@corp.com', 3, '2022-07-01', 55000.00, 'Designer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Charlie', 'Davis', 'cdavis@corp.com', 4, '2018-11-12', 75000.00, 'Accountant');

INSERT INTO projects (project_name, start_date, end_date, priority_level, department_id) VALUES ('System Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (project_name, start_date, end_date, priority_level, department_id) VALUES ('Employee Portal', '2023-02-01', '2023-06-01', 2, 2);
INSERT INTO projects (project_name, start_date, end_date, priority_level, department_id) VALUES ('Annual Audit', '2023-09-01', '2023-10-01', 1, 4);

INSERT INTO tasks (project_id, assigned_employee_id, task_description, deadline) VALUES (1, 1, 'Database Schema Update', '2023-05-01 17:00:00');
INSERT INTO tasks (project_id, assigned_employee_id, task_description, deadline) VALUES (1, 2, 'Architecture Review', '2023-06-01 17:00:00');
INSERT INTO tasks (project_id, assigned_employee_id, task_description, deadline) VALUES (2, 3, 'Policy Documentation', '2023-04-15 17:00:00');
INSERT INTO tasks (project_id, assigned_employee_id, task_description, deadline) VALUES (3, 5, 'Financial Report Gen', '2023-09-15 17:00:00');
INSERT INTO tasks (project_id, assigned_employee_id, task_description, deadline) VALUES (2, 4, 'UI Assets Creation', '2023-05-20 17:00:00');

INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_hours, is_lead) VALUES (1, 1, 'Backend Dev', 160, FALSE);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_hours, is_lead) VALUES (1, 2, 'Technical Lead', 80, TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_hours, is_lead) VALUES (2, 3, 'Project Coordinator', 40, TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_hours, is_lead) VALUES (3, 5, 'Financial Analyst', 120, TRUE);

INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (1, 1, 'Initial phase completed.');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (1, 2, 'Approved schema changes.');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (2, 3, 'Waiting for policy feedback.');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (3, 5, 'Audit prep started.');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (4, 4, 'UI draft submitted.');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE tasks ADD COLUMN estimated_effort_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_effort_hours INTEGER;
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);