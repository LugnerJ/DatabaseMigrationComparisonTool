DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER,
    owner_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Chicago', 150000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Austin', 300000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Research', 'Seattle', 600000);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, 'Lead Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 85000, 'Senior Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 70000, 'Coordinator');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (104, 'David', 'Davis', 'david@company.com', 2, '2022-06-10', 75000, 'Manager');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (105, 'Eve', 'White', 'eve@company.com', 3, '2018-02-20', 65000, 'HR Spec');

INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, owner_id) VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 1, 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, owner_id) VALUES (502, 'Brand Overhaul', '2023-02-01', '2023-06-01', 'Completed', 2, 104);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, owner_id) VALUES (503, 'Office Relocation', '2023-07-01', '2023-09-01', 'Pending', 3, 105);

INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, actual_hours, is_completed, assigned_to) VALUES (1001, 501, 'Set up AWS environment', 40, 35, TRUE, 101);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, actual_hours, is_completed, assigned_to) VALUES (1002, 501, 'Database migration', 80, 78, TRUE, 102);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, actual_hours, is_completed, assigned_to) VALUES (1003, 502, 'Logo design', 20, 20, TRUE, 103);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, actual_hours, is_completed, assigned_to) VALUES (1004, 502, 'Market analysis', 30, 25, TRUE, 104);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, actual_hours, is_completed, assigned_to) VALUES (1005, 503, 'Find new office space', 50, 0, FALSE, 105);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (1, 501, 101, 'Technical Lead');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (2, 501, 102, 'Developer');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (3, 502, 103, 'Content Strategist');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (4, 502, 104, 'Project Manager');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (5, 503, 105, 'Coordinator');

UPDATE employees SET salary = salary * 1.05 WHERE salary < 80000;
UPDATE projects SET status = 'Closed' WHERE end_date < CURRENT_DATE AND status != 'Completed';
UPDATE departments SET budget = budget + 50000 WHERE dept_name = 'Research';
UPDATE project_tasks SET actual_hours = estimated_hours WHERE is_completed = TRUE AND actual_hours = 0;
UPDATE projects SET priority = 1 WHERE project_name LIKE '%Migration%';

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 2;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (6, 'Sales Support', 'Dallas', 100000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (7, 'Logistics', 'Miami', 200000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (8, 'Finance', 'Boston', 450000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (9, 'Operations', 'Denver', 350000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (10, 'Testing', 'Austin', 150000);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (106, 'Frank', 'Miller', 'frank@company.com', 4, '2023-01-10', 55000, 'Junior Sales');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (107, 'Grace', 'Hopper', 'grace@company.com', 5, '2022-12-01', 90000, 'Researcher');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (108, 'Hank', 'Hill', 'hank@company.com', 7, '2021-08-15', 60000, 'Logistics Lead');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (109, 'Ivy', 'Irving', 'ivy@company.com', 8, '2020-05-20', 80000, 'Analyst');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (110, 'Jack', 'Jacks', 'jack@company.com', 9, '2019-09-12', 72000, 'Ops Manager');

UPDATE employees SET middle_name = 'Middle' WHERE emp_id < 105;
UPDATE projects SET version_code = 'V1.0' WHERE project_id < 505;
UPDATE departments SET contact_email = 'dept@company.com' WHERE dept_id < 11;
UPDATE project_tasks SET priority_level = 1 WHERE estimated_hours > 50;
UPDATE project_assignments SET is_primary = TRUE WHERE assignment_id < 3;

INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, owner_id) VALUES (504, 'System Upgrade', '2023-08-01', '2024-01-01', 'Active', 1, 102);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, owner_id) VALUES (505, 'Customer Outreach', '2023-09-01', '2023-11-01', 'Active', 2, 106);

INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, actual_hours, is_completed, assigned_to, priority_level) VALUES (1006, 504, 'Update servers', 100, 10, FALSE, 102, 1);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, actual_hours, is_completed, assigned_to, priority_level) VALUES (1007, 505, 'Cold calling', 60, 5, FALSE, 106, 2);

UPDATE departments SET budget = budget * 1.1 WHERE dept_name = 'Marketing';
UPDATE employees SET salary = 100000 WHERE job_title = 'Lead Dev';
UPDATE projects SET version_code = 'V2.0' WHERE project_name = 'Cloud Migration';
UPDATE project_assignments SET role_description = 'Lead Researcher' WHERE emp_id = 107;
UPDATE project_tasks SET is_completed = TRUE WHERE actual_hours >= estimated_hours;

GRANT ALL PRIVILEGES ON TABLE departments TO manager_role;
GRANT ALL PRIVILEGES ON TABLE employees TO manager_role;
GRANT ALL PRIVILEGES ON TABLE projects TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO manager_role;
GRANT USAGE ON SCHEMA public TO analyst_user;
GRANT SELECT ON TABLE departments TO analyst_user;
GRANT SELECT ON TABLE employees TO analyst_user;
GRANT SELECT ON TABLE projects TO analyst_user;
GRANT SELECT ON TABLE project_tasks TO analyst_user;
GRANT SELECT ON TABLE project_assignments TO analyst_user