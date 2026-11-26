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
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary NUMERIC(12, 2),
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    due_date TIMESTAMP,
    estimated_hours NUMERIC(5, 2),
    status VARCHAR(20) DEFAULT 'pending'
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Human Resources', 'Building C', 100000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Research', 'Lab 1', 750000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 1, 95000.00, 'Lead Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 1, 85000.00, 'Senior Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 2, 70000.00, 'Marketing Specialist');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (4, 'Diana', 'Prince', 'diana@company.com', 4, 80000.00, 'Account Manager');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (5, 'Eve', 'White', 'eve@company.com', 5, 90000.00, 'Researcher');

INSERT INTO projects (proj_id, proj_name, start_date, end_date, priority_level, manager_id) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (proj_id, proj_name, start_date, end_date, priority_level, manager_id) VALUES (2, 'Website Overhaul', '2023-03-01', '2023-09-01', 2, 2);
INSERT INTO projects (proj_id, proj_name, start_date, end_date, priority_level, manager_id) VALUES (3, 'Product Launch', '2023-06-01', '2023-11-01', 1, 4);

INSERT INTO project_tasks (task_id, proj_id, task_description, due_date, estimated_hours, status) VALUES (1, 1, 'Analyze existing architecture', '2023-02-01', 40.0, 'completed');
INSERT INTO project_tasks (task_id, proj_id, task_description, due_date, estimated_hours, status) VALUES (2, 1, 'Provision cloud resources', '2023-03-01', 80.0, 'in-progress');
INSERT INTO project_tasks (task_id, proj_id, task_description, due_date, estimated_hours, status) VALUES (3, 2, 'Design mockups', '2023-04-01', 20.0, 'completed');
INSERT INTO project_tasks (task_id, proj_id, task_description, due_date, estimated_hours, status) VALUES (4, 3, 'Create content calendar', '2023-07-01', 30.0, 'pending');

INSERT INTO project_assignments (assignment_id, emp_id, task_id) VALUES (1, 1, 1);
INSERT INTO project_assignments (assignment_id, emp_id, task_id) VALUES (2, 2, 2);
INSERT INTO project_assignments (assignment_id, emp_id, task_id) VALUES (3, 3, 3);
INSERT INTO project_assignments (assignment_id, emp_id, task_id) VALUES (4, 4, 4);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(20);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN actual_spend NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN currency VARCHAR(3);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(10);
ALTER TABLE projects ADD COLUMN vendor_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_emp_id INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN role_in_task VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hours_worked NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN is_approved BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN approver_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;