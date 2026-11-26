DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    location_name VARCHAR(255) NOT NULL,
    city VARCHAR(100),
    country VARCHAR(100),
    floor_count INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_id INTEGER REFERENCES office_locations(location_id),
    budget NUMERIC(15, 2),
    dept_code CHAR(5)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

INSERT INTO office_locations VALUES (1, 'HQ West', 'San Francisco', 'USA', 10, TRUE, CURRENT_TIMESTAMP);
INSERT INTO office_locations VALUES (2, 'Innovation Hub', 'Berlin', 'Germany', 5, TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (101, 'Engineering', 1, 500000.00, 'ENG01');
INSERT INTO departments VALUES (102, 'Marketing', 2, 250000.00, 'MKT01');
INSERT INTO employees VALUES (1, 'Alice', 'Smith', 'alice@company.com', 101, '2020-01-15', 95000.00, 'Lead Dev');
INSERT INTO employees VALUES (2, 'Bob', 'Jones', 'bob@company.com', 102, '2021-03-22', 82000.00, 'Analyst');
INSERT INTO projects VALUES (501, 'Cloud Migration', '2023-01-01', '2024-01-01', 'In Progress', 1);
INSERT INTO tasks VALUES (1001, 501, 'Database Setup', 1, 40, 35, 1);
INSERT INTO tasks VALUES (1002, 501, 'API Design', 2, 80, 70, 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1001, 'Setting up schema', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1001, 'Reviewing constraints', 1);
INSERT INTO project_assignments VALUES (1, 501, 1, 'Manager', '2023-01-01');
INSERT INTO project_assignments VALUES (2, 501, 2, 'Contributor', '2023-01-02');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN deadline DATE;

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title, phone_number) 
VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 101, '2022-05-10', 75000.00, 'Junior Dev', '555-0101');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title, phone_number) 
VALUES (4, 'Diana', 'Prince', 'diana@company.com', 102, '2022-06-15', 88000.00, 'Senior Analyst', '555-0102');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title, phone_number) 
VALUES (5, 'Edward', 'Norton', 'ed@company.com', 101, '2023-02-01', 92000.00, 'DevOps', '555-0103');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id, description) 
VALUES (502, 'Legacy Refactor', '2023-06-01', '2024-06-01', 'Planned', 1, 'Refactoring core services');
INSERT INTO tasks (task_id, project_id, task_name, priority, estimated_hours, actual_hours, assigned_to, deadline) 
VALUES (1003, 502, 'Code Analysis', 1, 20, 0, 4, '2023-07-01');
INSERT INTO tasks (task_id, project_id, task_name, priority, estimated_hours, actual_hours, assigned_to, deadline) 
VALUES (1004, 502, 'Dependency Audit', 2, 30, 0, 5, '2023-07-15');
INSERT INTO task_comments (task_id, comment_text, author_id, is_flagged) VALUES (1003, 'Starting analysis phase', 4, FALSE);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, assigned_date) 
VALUES (3, 502, 4, 'Lead Analyst', '2023-06-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, assigned_date) 
VALUES (4, 502, 5, 'Engineer', '2023-06-01');

UPDATE departments SET contact_email = 'eng-leads@company.com' WHERE dept_id = 101;
UPDATE departments SET contact_email = 'mkt-leads@company.com' WHERE dept_id = 102;
UPDATE tasks SET deadline = '2023-12-31' WHERE task_id = 1001;
UPDATE tasks SET deadline = '2024-01-15' WHERE task_id = 1002;
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 101;
UPDATE employees SET salary = salary * 1.03 WHERE dept_id = 102;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT ON task_comments TO manager_role;
GRANT SELECT, UPDATE ON projects TO manager_role;
GRANT SELECT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

INSERT INTO office_locations VALUES (3, 'APAC Branch', 'Singapore', 'Singapore', 20, TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (103, 'Global Sales', 3, 750000.00, 'SAL01');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title, phone_number) 
VALUES (6, 'Fiona', 'Gallagher', 'fiona@company.com', 103, '2023-08-01', 98000.00, 'Sales Manager', '555-0201');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id, description) 
VALUES (503, 'Market Expansion', '2023-09-01', '2024-09-01', 'Planning', 6, 'Expanding to APAC region');
INSERT INTO tasks (task_id, project_id, task_name, priority, estimated_hours, actual_hours, assigned_to, deadline) 
VALUES (1005, 503, 'Lead Generation', 1, 100, 0, 6, '2023-12-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, assigned_date) 
VALUES (5, 503, 6, 'Lead', '2023-09-01');