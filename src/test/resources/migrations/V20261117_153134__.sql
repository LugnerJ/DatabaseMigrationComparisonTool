DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    budget NUMERIC(15, 2),
    status VARCHAR(20)
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(150),
    due_date DATE,
    completion_percentage INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_date DATE
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments, employees, projects, project_milestones, project_tasks, task_comments, project_assignments TO manager_user;

INSERT INTO departments (department_id, department_name, location_code) VALUES (1, 'Engineering', 'NYC');
INSERT INTO departments (department_id, department_name, location_code) VALUES (2, 'Sales', 'LON');
INSERT INTO departments (department_id, department_name, location_code) VALUES (3, 'HR', 'BER');
INSERT INTO departments (department_id, department_name, location_code) VALUES (4, 'Marketing', 'TOK');
INSERT INTO departments (department_id, department_name, location_code) VALUES (5, 'Legal', 'PAR');

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (102, 'Bob', 'Johnson', 'bob@company.com', 2, '2019-05-20', 70000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', 1, '2021-03-10', 92000);

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, budget, status) VALUES (501, 'Apollo Cloud Migration', '2023-01-01', '2023-12-31', 101, 500000, 'ACTIVE');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, budget, status) VALUES (502, 'Global Sales Expansion', '2023-06-01', '2024-06-01', 102, 750000, 'PLANNING');

INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, assigned_to) VALUES (1001, 501, 'Configure AWS VPC', 1, 101);
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, assigned_to) VALUES (1002, 501, 'Setup CI/CD Pipeline', 2, 103);
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, assigned_to) VALUES (1003, 502, 'Market Analysis Report', 1, 102);

INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (5001, 1001, 101, 'VPC configuration successful.');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (5002, 1002, 103, 'Waiting for security team approval.');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (5003, 1003, 102, 'The market analysis is currently under review.');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_notes TEXT;
ALTER TABLE departments ADD COLUMN budget_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 103;

UPDATE projects SET project_notes = 'High priority initiative' WHERE project_id = 501;
UPDATE projects SET project_notes = 'Needs cross-department coordination' WHERE project_id = 502;

UPDATE departments SET budget_code = 'DEPT-ENG-001' WHERE department_id = 1;
UPDATE departments SET budget_code = 'DEPT-SAL-002' WHERE department_id = 2;

UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1001;
UPDATE project_tasks SET estimated_hours = 25 WHERE task_id = 1002;
UPDATE project_tasks SET estimated_hours = 120 WHERE task_id = 1003;

UPDATE task_comments SET visibility_level = 'PUBLIC' WHERE comment_id = 5001;
UPDATE task_comments SET visibility_level = 'PRIVATE' WHERE comment_id = 5002;
UPDATE task_comments SET visibility_level = 'PUBLIC' WHERE comment_id = 5003;

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, assigned_date) VALUES (9001, 501, 101, 'Lead Architect', '2023-01-05');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, assigned_date) VALUES (9002, 501, 103, 'Backend Engineer', '2023-01-06');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, assigned_date) VALUES (9003, 502, 102, 'Sales Lead', '2023-06-10');