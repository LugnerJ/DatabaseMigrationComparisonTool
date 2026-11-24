DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS report_viewer;
DROP ROLE IF EXISTS data_manager;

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
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE report_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE data_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO data_manager;

ALTER TABLE departments ALTER COLUMN dept_name SET STORAGE EXTENDED;
ALTER TABLE employees ALTER COLUMN email SET STORAGE EXTENDED;
ALTER TABLE projects ALTER COLUMN project_name SET STORAGE EXTENDED;
ALTER TABLE tasks ALTER COLUMN task_description SET STORAGE EXTENDED;
ALTER TABLE task_comments ALTER COLUMN comment_text SET STORAGE EXTENDED;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Human Resources', 'Building B', 100000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Marketing', 'Building C', 250000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice.smith@company.com', '2020-01-15', 85000.00, 1, TRUE);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob.jones@company.com', '2019-03-22', 72000.00, 1, TRUE);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie.brown@company.com', '2021-06-10', 65000.00, 2, TRUE);

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1, 101);
INSERT INTO projects VALUES (2, 'HR Portal Update', '2023-02-01', '2023-06-30', 'Completed', 2, 103);

INSERT INTO tasks VALUES (1, 1, 'Setup AWS environment', 101, '2023-02-15', 40, 35);
INSERT INTO tasks VALUES (2, 1, 'Database schema migration', 102, '2023-03-01', 80, 78);
INSERT INTO tasks VALUES (3, 2, 'Fix payroll bugs', 103, '2023-04-15', 20, 22);

INSERT INTO task_comments VALUES (1, 1, 'Infrastructure is ready', 101, CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (2, 2, 'Migration script executed successfully', 102, CURRENT_TIMESTAMP);

INSERT INTO project_assignments VALUES (1, 1, 101, 'Technical Lead', '2023-01-01');
INSERT INTO project_assignments VALUES (2, 1, 102, 'Developer', '2023-01-05');
INSERT INTO project_assignments VALUES (3, 2, 103, 'Project Coordinator', '2023-02-01');

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (104, 'Diana', 'Prince', 'diana.p@company.com', 95000.00, 4);
INSERT INTO projects (project_id, project_name, status, priority) VALUES (3, 'Global Expansion', 'Planned', 1);

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET status = 'Completed' WHERE project_id = 1;
UPDATE departments SET budget = budget + 50000 WHERE dept_id = 2;
UPDATE tasks SET actual_hours = actual_hours + 5 WHERE task_id = 3;
UPDATE employees SET is_active = FALSE WHERE emp_id = 103;

INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (3, 3, 'Finalized payroll adjustments.', 104);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (4, 3, 104, 'Strategy Lead');

ALTER TABLE employees ALTER COLUMN first_name SET STORAGE MAIN;
ALTER TABLE employees ALTER COLUMN last_name SET STORAGE MAIN;
ALTER TABLE tasks ALTER COLUMN task_description SET STORAGE MAIN;

INSERT INTO departments VALUES (5, 'Legal', 'Building E', 150000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (105, 'Eve', 'Adams', 'eve.adams@company.com', '2022-09-01', 90000.00, 5, TRUE);
INSERT INTO projects VALUES (4, 'Compliance Audit', '2023-11-01', NULL, 'Active', 1, 105);
INSERT INTO tasks VALUES (4, 4, 'Review contracts', 105, '2023-12-01', 100, 0);
INSERT INTO task_comments VALUES (4, 4, 'Audit initial phase started.', 105, CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (5, 4, 105, 'Legal Consultant', '2023-11-01');

UPDATE departments SET dept_name = 'Corporate Legal' WHERE dept_id = 5;
UPDATE employees SET salary = 92000.00 WHERE emp_id = 105;
UPDATE tasks SET due_date = '2023-12-15' WHERE task_id = 4;
UPDATE projects SET priority = 2 WHERE project_id = 4;

INSERT INTO departments (dept_id, dept_name, location) VALUES (6, 'IT Security', 'Building F');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (106, 'Frank', 'Castle', 'frank.c@company.com', 6);
INSERT INTO projects (project_id, project_name, status) VALUES (5, 'Network Hardening', 'Planning');
INSERT INTO tasks (task_id, project_id, task_description) VALUES (5, 5, 'Update firewall rules');
INSERT INTO task_comments (comment_id, task_id, comment_text) VALUES (5, 5, 'Reviewing current rulesets.');
INSERT INTO project_assignments (assignment_id, project_id, emp_id) VALUES (6, 5, 106);

UPDATE departments SET budget = 200000.00 WHERE dept_id = 6;
UPDATE employees SET salary = 98000.00 WHERE emp_id = 106;
UPDATE projects SET priority = 1 WHERE project_id = 5;
UPDATE tasks SET estimated_hours = 50 WHERE task_id = 5;
UPDATE project_assignments SET role_description = 'Security Analyst' WHERE assignment_id = 6