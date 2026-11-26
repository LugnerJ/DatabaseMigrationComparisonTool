DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS junior_dev_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    description TEXT,
    deadline TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    hours_allocated NUMERIC(5, 1)
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER junior_dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT, UPDATE ON project_tasks TO employee_role;
GRANT employee_role TO junior_dev_user;

INSERT INTO departments (dept_id, dept_name, dept_code, location, budget) VALUES (1, 'Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, location, budget) VALUES (2, 'Marketing', 'MKT', 'Building B', 250000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, location, budget) VALUES (3, 'HR', 'HR', 'Building C', 100000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, location, budget) VALUES (4, 'Sales', 'SLS', 'Building D', 300000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, location, budget) VALUES (5, 'IT', 'IT', 'Building A', 400000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000.00, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 72000.00, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-07-10', 65000.00, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 5, '2022-05-05', 95000.00, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (105, 'Edward', 'Norton', 'ed@company.com', 4, '2023-01-20', 55000.00, 'Active');

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level) VALUES (501, 'Cloud Migration', '2024-01-01', '2024-12-31', 101, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level) VALUES (502, 'Brand Refresh', '2024-02-01', '2024-06-01', 103, 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level) VALUES (503, 'Security Audit', '2024-03-01', '2024-09-01', 104, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level) VALUES (504, 'Internal Wiki', '2024-04-01', '2024-05-01', 101, 3);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level) VALUES (505, 'Client Portal', '2024-06-01', '2024-12-01', 104, 2);

INSERT INTO project_tasks (task_id, project_id, task_name, description, deadline, assigned_to) VALUES (1001, 501, 'Define Architecture', 'Detailed design of cloud infrastructure', '2024-02-01 17:00:00', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, description, deadline, assigned_to) VALUES (1002, 501, 'Implement VPC', 'Network configuration for cloud', '2024-03-01 17:00:00', 102);
INSERT INTO project_tasks (task_id, project_id, task_name, description, deadline, assigned_to) VALUES (1003, 502, 'Design Logos', 'Create new company branding assets', '2024-03-15 17:00:00', 103);
INSERT INTO project_tasks (task_id, project_id, task_name, description, deadline, assigned_to) VALUES (1004, 503, 'Identify Threats', 'Comprehensive scan of network', '2024-04-01 17:00:00', 104);
INSERT INTO project_tasks (task_id, project_id, task_name, description, deadline, assigned_to) VALUES (1005, 505, 'Design UI', 'Frontend design for client portal', '2024-07-01 17:00:00', 104);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (2001, 501, 101, 'Lead Architect', 160.0);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (2002, 501, 102, 'Network Engineer', 120.0);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (2003, 502, 103, 'Designer', 80.0);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (2004, 503, 104, 'Security Lead', 200.0);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (2005, 505, 104, 'Tech Lead', 150.0);

ALTER TABLE departments ADD COLUMN internal_note VARCHAR(255);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE departments RENAME COLUMN internal_note TO notes;
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(14, 2);
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_assignments ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments DROP COLUMN region;
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_profitable BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN classification VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_actual NUMERIC(5, 1);
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN review_date DATE;
ALTER TABLE departments ADD COLUMN capacity INTEGER;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN vendor_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimation_hours NUMERIC(5, 1);
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE project_tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE departments ADD COLUMN maintenance_day VARCHAR(10);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_factor INTEGER;
ALTER TABLE project_tasks ADD COLUMN progress_log TEXT;
ALTER TABLE project_assignments ADD COLUMN allocation_method VARCHAR(20)