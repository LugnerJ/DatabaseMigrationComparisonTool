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
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    lead_emp_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    priority INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Chicago', 150000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Finance', 'Boston', 300000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Sales', 'Austin', 400000);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, 75000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 3, 70000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (105, 'Edward', 'Norton', 'ed@company.com', 4, 90000);

INSERT INTO projects (project_id, project_name, lead_emp_id, status) VALUES (1, 'Cloud Migration', 101, 'active');
INSERT INTO projects (project_id, project_name, lead_emp_id, status) VALUES (2, 'Brand Refresh', 103, 'active');
INSERT INTO projects (project_id, project_name, lead_emp_id, status) VALUES (3, 'Annual Audit', 105, 'planned');
INSERT INTO projects (project_id, project_name, lead_emp_id, status) VALUES (4, 'Hiring Sprint', 104, 'planned');
INSERT INTO projects (project_id, project_name, lead_emp_id, status) VALUES (5, 'Q4 Expansion', 102, 'active');

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority) VALUES (1, 1, 'Architecture Design', 101, 1);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority) VALUES (2, 1, 'Database Schema', 102, 2);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority) VALUES (3, 2, 'Logo Design', 103, 1);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority) VALUES (4, 3, 'Inventory Check', 105, 3);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority) VALUES (5, 4, 'Interview Scheduling', 104, 2);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (1, 1, 101, 'Lead', 40);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (2, 1, 102, 'Developer', 30);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (3, 2, 103, 'Designer', 25);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (4, 3, 105, 'Analyst', 20);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (5, 4, 104, 'Coordinator', 35);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE departments ADD COLUMN division_head VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies_resolved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN remote_work_allowed BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN preferred_language VARCHAR(20);

UPDATE employees SET middle_name = 'Ann' WHERE emp_id = 101;
UPDATE employees SET middle_name = 'Lee' WHERE emp_id = 102;
UPDATE employees SET middle_name = 'Ray' WHERE emp_id = 103;
UPDATE employees SET middle_name = 'Joy' WHERE emp_id = 104;
UPDATE employees SET middle_name = 'Sam' WHERE emp_id = 105;

UPDATE projects SET description = 'Cloud Migration Process' WHERE project_id = 1;
UPDATE projects SET description = 'Brand Refresh Initiative' WHERE project_id = 2;
UPDATE projects SET description = 'Yearly Financial Audit' WHERE project_id = 3;
UPDATE projects SET description = 'Q3/Q4 Hiring Sprint' WHERE project_id = 4;
UPDATE projects SET description = 'International Market Expansion' WHERE project_id = 5;

UPDATE departments SET region = 'North' WHERE dept_id = 1;
UPDATE departments SET region = 'South' WHERE dept_id = 2;
UPDATE departments SET region = 'East' WHERE dept_id = 3;
UPDATE departments SET region = 'West' WHERE dept_id = 4;
UPDATE departments SET region = 'Central' WHERE dept_id = 5;

UPDATE project_tasks SET complexity_score = 5 WHERE task_id = 1;
UPDATE project_tasks SET complexity_score = 4 WHERE task_id = 2;
UPDATE project_tasks SET complexity_score = 3 WHERE task_id = 3;
UPDATE project_tasks SET complexity_score = 2 WHERE task_id = 4;
UPDATE project_tasks SET complexity_score = 4 WHERE task_id = 5;

UPDATE project_assignments SET skill_level = 5 WHERE assignment_id = 1;
UPDATE project_assignments SET skill_level = 4 WHERE assignment_id = 2;
UPDATE project_assignments SET skill_level = 3 WHERE assignment_id = 3;
UPDATE project_assignments SET skill_level = 4 WHERE assignment_id = 4;
UPDATE project_assignments SET skill_level = 5 WHERE assignment_id = 5;

ALTER TABLE employees RENAME COLUMN email TO contact_email;
ALTER TABLE departments RENAME COLUMN dept_name TO department_name;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE project_tasks RENAME COLUMN task_description TO details;
ALTER TABLE project_assignments RENAME COLUMN role_description TO job_role;

GRANT manager_role TO analyst_user;
REVOKE INSERT, UPDATE ON projects FROM analyst_user;
REVOKE INSERT, UPDATE ON employees FROM analyst_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO manager_role