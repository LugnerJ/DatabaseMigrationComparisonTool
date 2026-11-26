DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority VARCHAR(20),
    status VARCHAR(20),
    description TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    task_details TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER,
    start_date DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Sales', 'Building B', 300000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Building C', 150000);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, 'Manager');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title, manager_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-10', 75000, 'Developer', 101);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title, manager_id) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 1, '2022-06-01', 72000, 'Developer', 101);

INSERT INTO projects (project_id, project_name, start_date, end_date, priority, status) VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 'High', 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, status) VALUES (502, 'Mobile App', '2023-02-01', '2023-08-01', 'Medium', 'Active');

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, completed) VALUES (1001, 501, 'Setup VPC', 102, '2023-02-15', TRUE);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, completed) VALUES (1002, 501, 'Database Migration', 103, '2023-03-15', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, completed) VALUES (1003, 502, 'UI Design', 102, '2023-04-01', FALSE);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated, start_date) VALUES (2001, 501, 102, 'Lead Dev', 400, '2023-01-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated, start_date) VALUES (2002, 501, 103, 'Database Admin', 350, '2023-01-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated, start_date) VALUES (2003, 502, 102, 'Frontend Dev', 200, '2023-02-01');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN daily_rate NUMERIC(10, 2);

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'SAL-01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR-01' WHERE dept_id = 3;

UPDATE projects SET progress_percentage = 50, budget_estimate = 100000.00 WHERE project_id = 501;
UPDATE projects SET progress_percentage = 20, budget_estimate = 50000.00 WHERE project_id = 502;

UPDATE project_tasks SET priority_level = 1, estimated_hours = 40 WHERE task_id = 1001;
UPDATE project_tasks SET priority_level = 1, estimated_hours = 80 WHERE task_id = 1002;
UPDATE project_tasks SET priority_level = 2, estimated_hours = 60 WHERE task_id = 1003;

UPDATE project_assignments SET end_date = '2023-12-31', daily_rate = 500.00 WHERE assignment_id = 2001;
UPDATE project_assignments SET end_date = '2023-12-31', daily_rate = 550.00 WHERE assignment_id = 2002;
UPDATE project_assignments SET end_date = '2023-08-01', daily_rate = 450.00 WHERE assignment_id = 2003;

INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (4, 'Legal', 'Building D', 200000, 'LEG-01');
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (5, 'Marketing', 'Building E', 250000, 'MKT-01');
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (6, 'Operations', 'Building F', 400000, 'OPS-01');
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (7, 'Research', 'Building G', 600000, 'RES-01');
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (8, 'Finance', 'Building H', 350000, 'FIN-01');

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title, middle_name) VALUES (104, 'David', 'Miller', 'david@company.com', 2, '2019-11-20', 85000, 'Analyst', 'J');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title, middle_name) VALUES (105, 'Eve', 'Davis', 'eve@company.com', 3, '2020-05-15', 65000, 'Specialist', 'L');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title, middle_name) VALUES (106, 'Frank', 'Wilson', 'frank@company.com', 4, '2021-09-10', 95000, 'Attorney', 'M');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title, middle_name) VALUES (107, 'Grace', 'Moore', 'grace@company.com', 5, '2022-01-20', 70000, 'Manager', 'N');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title, middle_name) VALUES (108, 'Hank', 'Taylor', 'hank@company.com', 6, '2023-02-10', 80000, 'Director', 'O');

INSERT INTO projects (project_id, project_name, start_date, end_date, priority, status, progress_percentage, budget_estimate) VALUES (503, 'Brand Revamp', '2023-06-01', '2023-12-01', 'Medium', 'Planned', 0, 75000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, status, progress_percentage, budget_estimate) VALUES (504, 'New Warehouse', '2023-07-01', '2024-06-01', 'High', 'Active', 10, 500000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, status, progress_percentage, budget_estimate) VALUES (505, 'Legal Compliance', '2023-08-01', '2023-10-01', 'High', 'Active', 5, 20000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, status, progress_percentage, budget_estimate) VALUES (506, 'Market Research', '2023-09-01', '2023-11-01', 'Low', 'Planned', 0, 15000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, status, progress_percentage, budget_estimate) VALUES (507, 'Annual Audit', '2023-10-01', '2023-12-01', 'High', 'Planned', 0, 30000.00);

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, completed, priority_level, estimated_hours) VALUES (1004, 503, 'Logo Redesign', 107, '2023-07-15', FALSE, 2, 40);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, completed, priority_level, estimated_hours) VALUES (1005, 504, 'Site Selection', 108, '2023-08-15', FALSE, 1, 120);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, completed, priority_level, estimated_hours) VALUES (1006, 505, 'Review Contracts', 106, '2023-09-15', FALSE, 1, 30);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, completed, priority_level, estimated_hours) VALUES (1007, 506, 'Survey Data', 107, '2023-10-15', FALSE, 3, 50);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, completed, priority_level, estimated_hours) VALUES (1008, 507, 'Financial Report', 104, '2023-11-15', FALSE, 1, 60);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated, start_date, end_date, daily_rate) VALUES (2004, 503, 107, 'Coordinator', 100, '2023-06-01', '2023-12-01', 400.00);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated, start_date, end_date, daily_rate) VALUES (2005, 504, 108, 'Manager', 500, '2023-07-01', '2024-06-01', 600.00);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated, start_date, end_date, daily_rate) VALUES (2006, 505, 106, 'Legal Lead', 80, '2023-08-01', '2023-10-01', 700.00);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated, start_date, end_date, daily_rate) VALUES (2007, 506, 107, 'Analyst', 60, '2023-09-01', '2023-11-01', 350.00);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated, start_date, end_date, daily_rate) VALUES (2008, 507, 104, 'Auditor', 40, '2023-10-01', '2023-12-01', 450.00)