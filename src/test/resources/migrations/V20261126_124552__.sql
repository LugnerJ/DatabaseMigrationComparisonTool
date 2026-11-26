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
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50),
    office_phone VARCHAR(20),
    emergency_contact VARCHAR(100)
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employees(emp_id),
    description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    severity INTEGER,
    notes TEXT,
    created_by VARCHAR(50),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    assignment_date DATE,
    percent_allocation INTEGER,
    is_lead BOOLEAN,
    comments TEXT,
    approved_by VARCHAR(50),
    version_number INTEGER DEFAULT 1
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 5000000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 2000000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Human Resources', 'Chicago', 1000000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, '2020-01-15', 95000.00, 'Senior Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 1, '2021-03-22', 105000.00, 'Team Lead');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (103, 'Robert', 'Brown', 'rbrown@corp.com', 2, '2019-11-05', 85000.00, 'Analyst');

INSERT INTO projects (proj_id, proj_name, start_date, end_date, priority, status, manager_id, estimated_hours) VALUES (5001, 'Cloud Migration', '2023-06-01', '2024-06-01', 1, 'In Progress', 102, 2000);
INSERT INTO projects (proj_id, proj_name, start_date, end_date, priority, status, manager_id, estimated_hours) VALUES (5002, 'Brand Refresh', '2023-08-01', '2023-12-01', 2, 'Planning', 103, 500);

INSERT INTO project_tasks (task_id, proj_id, task_name, assigned_to, due_date, severity) VALUES (9001, 5001, 'Provision Servers', 101, '2023-07-01', 1);
INSERT INTO project_tasks (task_id, proj_id, task_name, assigned_to, due_date, severity) VALUES (9002, 5001, 'Migrate DB', 101, '2023-08-01', 1);
INSERT INTO project_tasks (task_id, proj_id, task_name, assigned_to, due_date, severity) VALUES (9003, 5002, 'Market Analysis', 103, '2023-09-01', 2);

INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_name, assignment_date, percent_allocation, is_lead) VALUES (7001, 5001, 101, 'Developer', '2023-06-01', 100, FALSE);
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_name, assignment_date, percent_allocation, is_lead) VALUES (7002, 5001, 102, 'Project Manager', '2023-06-01', 50, TRUE);
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_name, assignment_date, percent_allocation, is_lead) VALUES (7003, 5002, 103, 'Analyst', '2023-08-01', 100, TRUE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(100);
ALTER TABLE employees ADD COLUMN city VARCHAR(50);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(15);
ALTER TABLE employees ADD COLUMN country VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN internal_project BOOLEAN;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN q1_goal_achievement INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_start_date DATE;
ALTER TABLE project_tasks ADD COLUMN actual_end_date DATE;
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN flagged BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN task_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;