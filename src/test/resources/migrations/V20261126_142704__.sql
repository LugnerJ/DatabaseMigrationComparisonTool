DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    manager_name VARCHAR(100)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    job_title VARCHAR(100),
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    years_experience INTEGER,
    is_remote BOOLEAN DEFAULT FALSE,
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_level INTEGER,
    tags VARCHAR(255),
    notes TEXT
);

CREATE TABLE employee_projects (
    rel_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER,
    role_in_project VARCHAR(100),
    start_date DATE,
    end_date DATE,
    is_lead BOOLEAN,
    allocation_percentage INTEGER,
    project_phase VARCHAR(50),
    performance_score INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT developer_role TO app_user;

ALTER TABLE departments ADD COLUMN IF NOT EXISTS region VARCHAR(50);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS cost_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS is_international BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS tier_level INTEGER;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS clearance_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS birth_date DATE;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS preferred_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS version_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS peer_reviewer_id INTEGER;
ALTER TABLE employee_projects ADD COLUMN IF NOT EXISTS feedback_received TEXT;
ALTER TABLE employee_projects ADD COLUMN IF NOT EXISTS internal_cost_code VARCHAR(20);
ALTER TABLE employee_projects ADD COLUMN IF NOT EXISTS billing_rate INTEGER;
ALTER TABLE employee_projects ADD COLUMN IF NOT EXISTS travel_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_projects ADD COLUMN IF NOT EXISTS approval_status VARCHAR(50);

INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (1, 'Engineering', 'ENG');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (2, 'Human Resources', 'HR');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (3, 'Finance', 'FIN');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (4, 'Marketing', 'MKT');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (5, 'Operations', 'OPS');

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id) VALUES (101, 'John', 'Doe', 'j.doe@company.com', '2020-01-15', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id) VALUES (102, 'Jane', 'Smith', 'j.smith@company.com', '2019-03-22', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id) VALUES (103, 'Alice', 'Brown', 'a.brown@company.com', '2021-06-10', 2);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id) VALUES (104, 'Bob', 'Davis', 'b.davis@company.com', '2018-11-05', 3);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id) VALUES (105, 'Charlie', 'Wilson', 'c.wilson@company.com', '2022-02-28', 4);

INSERT INTO project_tasks (task_id, task_name, assigned_to) VALUES (1001, 'Migration Planning', 101);
INSERT INTO project_tasks (task_id, task_name, assigned_to) VALUES (1002, 'Schema Validation', 101);
INSERT INTO project_tasks (task_id, task_name, assigned_to) VALUES (1003, 'Permission Audit', 102);
INSERT INTO project_tasks (task_id, task_name, assigned_to) VALUES (1004, 'User Cleanup', 103);
INSERT INTO project_tasks (task_id, task_name, assigned_to) VALUES (1005, 'Index Maintenance', 105);

INSERT INTO employee_projects (rel_id, emp_id, project_id) VALUES (1, 101, 500);
INSERT INTO employee_projects (rel_id, emp_id, project_id) VALUES (2, 102, 500);
INSERT INTO employee_projects (rel_id, emp_id, project_id) VALUES (3, 103, 501);
INSERT INTO employee_projects (rel_id, emp_id, project_id) VALUES (4, 104, 502);
INSERT INTO employee_projects (rel_id, emp_id, project_id) VALUES (5, 105, 503);