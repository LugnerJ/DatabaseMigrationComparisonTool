DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    budget INTEGER,
    owner_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER,
    estimated_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    assigned_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location) VALUES (1, 'Engineering', 'Building A');
INSERT INTO departments (dept_id, dept_name, location) VALUES (2, 'Marketing', 'Building B');
INSERT INTO departments (dept_id, dept_name, location) VALUES (3, 'Human Resources', 'Building C');
INSERT INTO departments (dept_id, dept_name, location) VALUES (4, 'Sales', 'Building D');
INSERT INTO departments (dept_id, dept_name, location) VALUES (5, 'Operations', 'Building E');

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 88000, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-07-10', 75000, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (104, 'David', 'Davis', 'david@company.com', 2, '2022-05-01', 72000, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (105, 'Eve', 'White', 'eve@company.com', 3, '2018-11-12', 68000, 'Active');

INSERT INTO projects (project_id, project_name, start_date, budget, owner_id) VALUES (5001, 'Cloud Migration', '2023-01-01', 500000, 101);
INSERT INTO projects (project_id, project_name, start_date, budget, owner_id) VALUES (5002, 'Brand Refresh', '2023-02-15', 250000, 103);
INSERT INTO projects (project_id, project_name, start_date, budget, owner_id) VALUES (5003, 'Global Expansion', '2023-06-01', 750000, 102);

INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, estimated_hours, is_completed) VALUES (9001, 5001, 'Infrastructure audit', 1, 40, TRUE);
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, estimated_hours, is_completed) VALUES (9002, 5001, 'Data migration', 2, 120, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, estimated_hours, is_completed) VALUES (9003, 5002, 'Graphic design assets', 3, 80, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, estimated_hours, is_completed) VALUES (9004, 5003, 'Market research', 1, 200, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, estimated_hours, is_completed) VALUES (9005, 5003, 'Regulatory compliance check', 1, 150, FALSE);

INSERT INTO task_comments (comment_id, task_id, comment_text, author_name) VALUES (1, 9001, 'Looks good', 'Alice');
INSERT INTO task_comments (comment_id, task_id, comment_text, author_name) VALUES (2, 9002, 'Pending server access', 'Bob');
INSERT INTO task_comments (comment_id, task_id, comment_text, author_name) VALUES (3, 9003, 'Drafts submitted', 'Charlie');

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assigned_date) VALUES (1, 5001, 101, 'Lead Architect', '2023-01-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assigned_date) VALUES (2, 5001, 102, 'Engineer', '2023-01-05');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assigned_date) VALUES (3, 5002, 103, 'Design Lead', '2023-02-15');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assigned_date) VALUES (4, 5002, 104, 'Creative Designer', '2023-02-16');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assigned_date) VALUES (5, 5003, 101, 'Project Sponsor', '2023-06-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN status_code INTEGER;
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;

UPDATE employees SET phone_number = '555-0101', address = '123 Maple St' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102', address = '456 Oak St' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103', address = '789 Pine St' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104', address = '321 Elm St' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0105', address = '654 Birch St' WHERE emp_id = 105;

UPDATE projects SET status_code = 1, priority_rank = 1 WHERE project_id = 5001;
UPDATE projects SET status_code = 2, priority_rank = 2 WHERE project_id = 5002;
UPDATE projects SET status_code = 1, priority_rank = 1 WHERE project_id = 5003;

UPDATE departments SET manager_id = 101 WHERE dept_id = 1;
UPDATE departments SET manager_id = 103 WHERE dept_id = 2;
UPDATE departments SET manager_id = 105 WHERE dept_id = 3;

UPDATE project_tasks SET due_date = '2023-12-31', assigned_to = 101 WHERE task_id = 9001;
UPDATE project_tasks SET due_date = '2024-06-30', assigned_to = 102 WHERE task_id = 9002;
UPDATE project_tasks SET due_date = '2024-03-15', assigned_to = 104 WHERE task_id = 9003;
UPDATE project_tasks SET due_date = '2024-12-01', assigned_to = 101 WHERE task_id = 9004;
UPDATE project_tasks SET due_date = '2024-11-20', assigned_to = 102 WHERE task_id = 9005;

UPDATE task_comments SET visibility_level = 'Public', importance_score = 5 WHERE comment_id = 1;
UPDATE task_comments SET visibility_level = 'Internal', importance_score = 8 WHERE comment_id = 2;
UPDATE task_comments SET visibility_level = 'Public', importance_score = 4 WHERE comment_id = 3;

UPDATE project_assignments SET contract_type = 'Full-time', hours_allocated = 40 WHERE assignment_id = 1;
UPDATE project_assignments SET contract_type = 'Full-time', hours_allocated = 35 WHERE assignment_id = 2;
UPDATE project_assignments SET contract_type = 'Part-time', hours_allocated = 20 WHERE assignment_id = 3;
UPDATE project_assignments SET contract_type = 'Contract', hours_allocated = 10 WHERE assignment_id = 4;
UPDATE project_assignments SET contract_type = 'Full-time', hours_allocated = 5 WHERE assignment_id = 5;