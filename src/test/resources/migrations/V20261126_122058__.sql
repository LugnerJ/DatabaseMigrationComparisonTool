DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_meta;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_limit NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    estimated_hours INTEGER,
    completion_percentage INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    assignment_role VARCHAR(50),
    hours_allocated INTEGER
);

CREATE TABLE company_meta (
    meta_key VARCHAR(50) PRIMARY KEY,
    meta_value VARCHAR(255),
    updated_at TIMESTAMP WITH TIME ZONE
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (dept_id, dept_name, office_location, budget_limit) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_limit) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_limit) VALUES (3, 'Human Resources', 'Building C', 100000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_limit) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_limit) VALUES (5, 'Support', 'Building A', 150000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000, 'Lead Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 85000, 'Junior Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, 70000, 'Marketer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 4, 80000, 'Sales Lead');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (105, 'Edward', 'Norton', 'edward@company.com', 3, 65000, 'HR Admin');

INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority_level) VALUES (10, 'Alpha Platform', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority_level) VALUES (11, 'Beta Campaign', '2023-03-01', '2023-09-01', 'Active', 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority_level) VALUES (12, 'Gamma Portal', '2023-05-01', '2024-05-01', 'Planned', 3);

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (1001, 10, 'Database Schema Design', 101, 40, 100);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (1002, 10, 'API Development', 102, 120, 50);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, estimated_hours, completion_percentage) VALUES (1003, 11, 'Social Media Blast', 103, 20, 80);

INSERT INTO project_assignments (assignment_id, emp_id, project_id, assignment_role, hours_allocated) VALUES (1, 101, 10, 'Architect', 100);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, assignment_role, hours_allocated) VALUES (2, 102, 10, 'Developer', 200);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, assignment_role, hours_allocated) VALUES (3, 103, 11, 'Manager', 50);

INSERT INTO company_meta (meta_key, meta_value, updated_at) VALUES ('version', '1.0.0', CURRENT_TIMESTAMP);
INSERT INTO company_meta (meta_key, meta_value, updated_at) VALUES ('environment', 'production', CURRENT_TIMESTAMP);

ALTER TABLE employees ADD COLUMN active_status VARCHAR(20) DEFAULT 'employed';
ALTER TABLE employees ADD COLUMN previous_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_total INTEGER;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(200);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN active_participation BOOLEAN DEFAULT TRUE;
ALTER TABLE company_meta ADD COLUMN created_by VARCHAR(50);
ALTER TABLE company_meta ADD COLUMN note TEXT;

UPDATE employees SET active_status = 'employed' WHERE emp_id > 0;
UPDATE projects SET budget_total = 100000 WHERE project_id = 10;
UPDATE projects SET budget_total = 50000 WHERE project_id = 11;
UPDATE projects SET budget_total = 75000 WHERE project_id = 12;
UPDATE departments SET internal_code = 'ENG' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR' WHERE dept_id = 3;
UPDATE departments SET internal_code = 'SLS' WHERE dept_id = 4;
UPDATE departments SET internal_code = 'SUP' WHERE dept_id = 5;
UPDATE project_tasks SET priority = 'High' WHERE task_id = 1001;
UPDATE project_tasks SET priority = 'Medium' WHERE task_id = 1002;
UPDATE project_tasks SET priority = 'Low' WHERE task_id = 1003;

INSERT INTO company_meta (meta_key, meta_value, updated_at, created_by, note) VALUES ('migration_status', 'complete', CURRENT_TIMESTAMP, 'admin_system', 'Initial migration execution complete.');