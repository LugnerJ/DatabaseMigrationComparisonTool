DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_user;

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
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    rank_level INTEGER DEFAULT 1,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    project_status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    estimated_hours INTEGER,
    completed_date DATE,
    notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER,
    start_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE employee_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 200000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Building C', 100000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Research', 'Lab 1', 750000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 65000.00, 2);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (104, 'Diana', 'Prince', 'diana@company.com', '2022-07-10', 95000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (105, 'Eve', 'Davis', 'eve@company.com', '2023-01-01', 58000.00, 3);

INSERT INTO projects (project_id, project_name, start_date, dept_id, project_status, priority_level) VALUES (501, 'Migration', '2024-01-01', 1, 'In Progress', 1);
INSERT INTO projects (project_id, project_name, start_date, dept_id, project_status, priority_level) VALUES (502, 'Campaign', '2024-02-01', 2, 'Planning', 2);
INSERT INTO projects (project_id, project_name, start_date, dept_id, project_status, priority_level) VALUES (503, 'Hiring', '2024-03-01', 3, 'In Progress', 3);
INSERT INTO projects (project_id, project_name, start_date, dept_id, project_status, priority_level) VALUES (504, 'Analytics', '2024-04-01', 5, 'Research', 1);
INSERT INTO projects (project_id, project_name, start_date, dept_id, project_status, priority_level) VALUES (505, 'Expansion', '2024-05-01', 4, 'Planning', 2);

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, estimated_hours) VALUES (1001, 501, 'Database Schema', 101, 40);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, estimated_hours) VALUES (1002, 501, 'API Design', 102, 80);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, estimated_hours) VALUES (1003, 502, 'Market Research', 103, 20);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, estimated_hours) VALUES (1004, 503, 'Interviewing', 105, 30);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, estimated_hours) VALUES (1005, 504, 'Data Mining', 104, 120);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (2001, 501, 101, 'Lead', 100);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (2002, 501, 102, 'Dev', 100);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (2003, 502, 103, 'Analyst', 50);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (2004, 503, 105, 'Coordinator', 60);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (2005, 504, 104, 'Scientist', 150);

ALTER TABLE employees ADD COLUMN seniority_score INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN estimated_budget NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN milestone_date DATE;
ALTER TABLE project_assignments ADD COLUMN access_level INTEGER DEFAULT 1;

UPDATE employees SET seniority_score = 10 WHERE hire_date < '2020-01-01';
UPDATE employees SET seniority_score = 5 WHERE hire_date >= '2020-01-01';
UPDATE projects SET region = 'North' WHERE dept_id = 1;
UPDATE projects SET region = 'South' WHERE dept_id = 2;
UPDATE departments SET category = 'Operations' WHERE dept_id = 1;
UPDATE departments SET category = 'Admin' WHERE dept_id = 3;
UPDATE project_tasks SET complexity_level = 'High' WHERE estimated_hours > 50;
UPDATE project_tasks SET complexity_level = 'Low' WHERE estimated_hours <= 50;
UPDATE project_assignments SET access_level = 2 WHERE role_description = 'Lead';
UPDATE project_assignments SET access_level = 1 WHERE role_description != 'Lead';

UPDATE employees SET is_remote = TRUE WHERE emp_id = 101;
UPDATE employees SET is_remote = TRUE WHERE emp_id = 104;
UPDATE employees SET is_remote = FALSE WHERE emp_id = 102;
UPDATE employees SET is_remote = FALSE WHERE emp_id = 103;
UPDATE employees SET is_remote = FALSE WHERE emp_id = 105;

UPDATE projects SET estimated_budget = 100000.00 WHERE project_id = 501;
UPDATE projects SET estimated_budget = 50000.00 WHERE project_id = 502;
UPDATE projects SET estimated_budget = 20000.00 WHERE project_id = 503;
UPDATE projects SET estimated_budget = 200000.00 WHERE project_id = 504;
UPDATE projects SET estimated_budget = 75000.00 WHERE project_id = 505;

UPDATE departments SET manager_id = 101 WHERE dept_id = 1;
UPDATE departments SET manager_id = 103 WHERE dept_id = 2;
UPDATE departments SET manager_id = 105 WHERE dept_id = 3;

UPDATE project_tasks SET priority_rank = 1 WHERE estimated_hours > 100;
UPDATE project_tasks SET priority_rank = 2 WHERE estimated_hours <= 100 AND estimated_hours > 50;
UPDATE project_tasks SET priority_rank = 3 WHERE estimated_hours <= 50;

UPDATE project_assignments SET milestone_date = '2024-12-31' WHERE project_id = 501;
UPDATE project_assignments SET milestone_date = '2024-06-30' WHERE project_id = 502;
UPDATE project_assignments SET milestone_date = '2024-09-30' WHERE project_id = 503;
UPDATE project_assignments SET milestone_date = '2025-01-01' WHERE project_id = 504;
UPDATE project_assignments SET milestone_date = '2024-11-15' WHERE project_id = 505;

ALTER TABLE employees ADD COLUMN review_cycle_months INTEGER;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE departments ADD COLUMN office_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_profitable BOOLEAN;
ALTER TABLE projects ADD COLUMN is_urgent BOOLEAN;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_assignments ADD COLUMN efficiency_rating NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;

UPDATE employees SET review_cycle_months = 12;
UPDATE employees SET next_review_date = '2025-01-01';
UPDATE departments SET office_code = 'HQ-A' WHERE dept_id = 1;
UPDATE departments SET office_code = 'HQ-B' WHERE dept_id = 2;
UPDATE departments SET is_profitable = TRUE;
UPDATE projects SET is_urgent = FALSE;
UPDATE projects SET owner_id = 101 WHERE project_id = 501;
UPDATE projects SET owner_id = 103 WHERE project_id = 502;
UPDATE project_tasks SET is_blocked = FALSE;
UPDATE project_assignments SET efficiency_rating = 1.00;
UPDATE project_assignments SET overtime_eligible = TRUE;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT USAGE ON SCHEMA public TO employee_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO employee_user;

SELECT 1 FROM employees WHERE salary > 50000;
SELECT dept_name FROM departments WHERE budget > 200000;
SELECT project_name FROM projects WHERE priority_level = 1;
SELECT task_name FROM project_tasks WHERE complexity_level = 'High';
SELECT role_description FROM project_assignments WHERE hours_allocated > 80;

ALTER TABLE employees ADD COLUMN language_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN total_documentation_pages INTEGER;
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN client_visible BOOLEAN;

UPDATE employees SET language_code = 'EN';
UPDATE employees SET timezone = 'UTC';
UPDATE departments SET fax_number = '000-000-0000';
UPDATE departments SET department_head_email = 'head@company.com';
UPDATE projects SET total_documentation_pages = 0;
UPDATE project_tasks SET subtask_count = 0;
UPDATE project_tasks SET last_updated_by = 'admin';
UPDATE project_assignments SET feedback_score = 5;
UPDATE project_assignments SET client_visible = FALSE;

SELECT COUNT(*) FROM employees;
SELECT COUNT(*) FROM departments;
SELECT COUNT(*) FROM projects;
SELECT COUNT(*) FROM project_tasks;
SELECT COUNT(*) FROM project_assignments;

ALTER TABLE employees ADD COLUMN is_contractor BOOLEAN;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_website VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN regulatory_compliance_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resource_dependency_ids INTEGER[];
ALTER TABLE project_tasks ADD COLUMN version_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);

UPDATE employees SET is_contractor = FALSE;
UPDATE employees SET emergency_contact = 'N/A';
UPDATE departments SET internal_website = 'http://intranet.local';
UPDATE projects SET risk_assessment_score = 0;
UPDATE project_tasks SET version_number = 1;
UPDATE project_assignments SET billing_rate = 0.00;
UPDATE project_assignments SET contract_type = 'Full-Time';

ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE employees ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN parking_lot_id INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN marketing_campaign_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tool_requirement VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);

UPDATE employees SET profile_summary = 'Expert';
UPDATE departments SET floor_number = 1;
UPDATE projects SET target_market = 'Global';
UPDATE project_tasks SET tool_requirement = 'None';
UPDATE project_tasks SET security_classification = 'Public';
UPDATE project_assignments SET shift_pattern = 'Standard';

SELECT NOW();
SELECT CURRENT_USER;
SELECT version();