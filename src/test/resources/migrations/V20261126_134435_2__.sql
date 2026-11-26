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
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(100),
    office_code VARCHAR(10),
    headcount INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(50),
    phone_number VARCHAR(20),
    address_line_1 VARCHAR(200),
    city VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(50),
    is_manager BOOLEAN DEFAULT FALSE,
    employment_status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    budget_allocated INTEGER,
    priority_level INTEGER,
    client_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(100),
    description TEXT,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(emp_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50),
    hours_per_week INTEGER,
    start_date DATE,
    active_assignment BOOLEAN DEFAULT TRUE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

INSERT INTO departments (dept_id, dept_name, location, budget, headcount) VALUES (1, 'Engineering', 'New York', 500000.00, 10);
INSERT INTO departments (dept_id, dept_name, location, budget, headcount) VALUES (2, 'Marketing', 'London', 250000.00, 5);
INSERT INTO departments (dept_id, dept_name, location, budget, headcount) VALUES (3, 'HR', 'Berlin', 150000.00, 3);
INSERT INTO departments (dept_id, dept_name, location, budget, headcount) VALUES (4, 'Finance', 'Tokyo', 300000.00, 4);
INSERT INTO departments (dept_id, dept_name, location, budget, headcount) VALUES (5, 'Sales', 'Paris', 400000.00, 8);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, 95000, 'Senior Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, 98000, 'Lead Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (103, 'Alice', 'Brown', 'alice.b@corp.com', 2, 85000, 'Manager');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (104, 'Bob', 'White', 'bob.w@corp.com', 4, 92000, 'Analyst');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (105, 'Charlie', 'Davis', 'c.davis@corp.com', 5, 88000, 'Sales Rep');

INSERT INTO projects (project_id, project_name, status, budget_allocated, department_id) VALUES (1001, 'Alpha Migration', 'Active', 100000, 1);
INSERT INTO projects (project_id, project_name, status, budget_allocated, department_id) VALUES (1002, 'Beta Refactor', 'Pending', 50000, 1);
INSERT INTO projects (project_id, project_name, status, budget_allocated, department_id) VALUES (1003, 'Gamma Launch', 'Active', 75000, 2);

INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to) VALUES (501, 1001, 'Schema Design', 'Create tables', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to) VALUES (502, 1001, 'Data Import', 'Load csv', 102);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to) VALUES (503, 1003, 'Social Campaign', 'Launch ads', 103);

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_assignments ALTER COLUMN active_assignment SET DEFAULT TRUE;

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_proj_dept ON projects(department_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_task_emp ON project_tasks(assigned_to);
CREATE INDEX idx_dept_name ON departments(dept_name);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_proj_name ON projects(project_name);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_assign_emp ON project_assignments(emp_id);
CREATE INDEX idx_assign_proj ON project_assignments(project_id)