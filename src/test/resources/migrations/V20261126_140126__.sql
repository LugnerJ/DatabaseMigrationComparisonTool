DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS migration_user;

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE ROLE migration_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    hours_allocated INTEGER,
    role_in_project VARCHAR(50)
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT ON project_tasks TO employee_role;
GRANT SELECT ON project_assignments TO employee_role;

GRANT manager_role TO migration_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 5000000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Sales', 'Building B', 2000000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Building C', 1000000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (101, 'John', 'Doe', 'jdoe@company.com', 1, 95000, 'Senior Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (102, 'Jane', 'Smith', 'jsmith@company.com', 1, 98000, 'Tech Lead');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (103, 'Alice', 'Brown', 'abrown@company.com', 2, 75000, 'Sales Rep');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (104, 'Bob', 'Wilson', 'bwilson@company.com', 3, 70000, 'HR Specialist');

INSERT INTO projects (proj_id, proj_name, start_date, dept_id, status) VALUES (501, 'Cloud Migration', '2023-01-01', 1, 'In Progress');
INSERT INTO projects (proj_id, proj_name, start_date, dept_id, status) VALUES (502, 'Market Expansion', '2023-03-15', 2, 'Planning');

INSERT INTO project_tasks (task_id, proj_id, task_description, priority, assigned_to) VALUES (1001, 501, 'Setup Kubernetes Cluster', 1, 101);
INSERT INTO project_tasks (task_id, proj_id, task_description, priority, assigned_to) VALUES (1002, 501, 'Database Sharding', 2, 102);
INSERT INTO project_tasks (task_id, proj_id, task_description, priority, assigned_to) VALUES (1003, 502, 'Client Outreach', 1, 103);

INSERT INTO project_assignments (assignment_id, proj_id, emp_id, hours_allocated, role_in_project) VALUES (9001, 501, 101, 160, 'Developer');
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, hours_allocated, role_in_project) VALUES (9002, 501, 102, 120, 'Lead');
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, hours_allocated, role_in_project) VALUES (9003, 502, 103, 200, 'Sales Lead');

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20) DEFAULT 'Junior';
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;

UPDATE employees SET seniority_level = 'Senior' WHERE salary > 90000;
UPDATE employees SET seniority_level = 'Mid' WHERE salary >= 75000 AND salary <= 90000;
UPDATE projects SET priority_score = 10 WHERE status = 'In Progress';
UPDATE projects SET priority_score = 5 WHERE status = 'Planning';
UPDATE project_tasks SET due_date = '2023-12-31';
UPDATE project_assignments SET is_primary = TRUE WHERE role_in_project IN ('Lead', 'Sales Lead');

INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (4, 'Legal', 'Building A', 800000.00, 'LGL-01');
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (5, 'Marketing', 'Building B', 1500000.00, 'MKT-01');
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (6, 'Operations', 'Building C', 2500000.00, 'OPS-01');

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title, seniority_level) VALUES (105, 'Charlie', 'Davis', 'cdavis@company.com', 4, 110000, 'Lawyer', 'Senior');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title, seniority_level) VALUES (106, 'Diana', 'Evans', 'devans@company.com', 5, 85000, 'Analyst', 'Mid');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title, seniority_level) VALUES (107, 'Frank', 'Foster', 'ffoster@company.com', 6, 92000, 'Manager', 'Senior');

INSERT INTO projects (proj_id, proj_name, start_date, dept_id, status, priority_score) VALUES (503, 'Branding Refresh', '2023-06-01', 5, 'Active', 8);
INSERT INTO projects (proj_id, proj_name, start_date, dept_id, status, priority_score) VALUES (504, 'Compliance Audit', '2023-07-01', 4, 'Active', 9);

INSERT INTO project_tasks (task_id, proj_id, task_description, priority, assigned_to, due_date) VALUES (1004, 503, 'Logo Design', 2, 106, '2023-09-01');
INSERT INTO project_tasks (task_id, proj_id, task_description, priority, assigned_to, due_date) VALUES (1005, 504, 'Policy Review', 1, 105, '2023-10-01');

INSERT INTO project_assignments (assignment_id, proj_id, emp_id, hours_allocated, role_in_project, is_primary) VALUES (9004, 503, 106, 80, 'Designer', TRUE);
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, hours_allocated, role_in_project, is_primary) VALUES (9005, 504, 105, 100, 'Lead Legal', TRUE);

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'SAL-01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR-01' WHERE dept_id = 3;

ALTER TABLE employees RENAME COLUMN job_title TO designation;
ALTER TABLE projects RENAME COLUMN status TO workflow_state;

INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (7, 'Research', 'Building D', 3000000.00, 'RND-01');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, designation, seniority_level) VALUES (108, 'Grace', 'Green', 'ggreen@company.com', 7, 120000, 'Researcher', 'Senior');
INSERT INTO projects (proj_id, proj_name, start_date, dept_id, workflow_state, priority_score) VALUES (505, 'AI Development', '2023-08-01', 7, 'Research', 10);
INSERT INTO project_tasks (task_id, proj_id, task_description, priority, assigned_to, due_date) VALUES (1006, 505, 'Model Training', 1, 108, '2024-01-01');
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, hours_allocated, role_in_project, is_primary) VALUES (9006, 505, 108, 500, 'Lead Scientist', TRUE);

COMMIT;