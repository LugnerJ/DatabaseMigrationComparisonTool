DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20),
    salary INTEGER,
    performance_rating SMALLINT,
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    title VARCHAR(200),
    description TEXT,
    priority SMALLINT,
    deadline TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(emp_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(20),
    complexity_score INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES tasks(task_id),
    role_name VARCHAR(50),
    start_date DATE,
    end_date DATE,
    is_billable BOOLEAN DEFAULT TRUE,
    billing_rate INTEGER
);
INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000);
INSERT INTO departments (dept_id, name, location, budget) VALUES (3, 'HR', 'Chicago', 150000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, status, salary, performance_rating) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 'Full-time', 95000, 5);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, status, salary, performance_rating) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 1, 'Full-time', 88000, 4);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, status, salary, performance_rating) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 2, 'Contract', 75000, 3);
INSERT INTO tasks (task_id, title, description, priority, assigned_to, estimated_hours, status) VALUES (1, 'Database Schema Design', 'Define tables and relationships', 1, 101, 20, 'In Progress');
INSERT INTO tasks (task_id, title, description, priority, assigned_to, estimated_hours, status) VALUES (2, 'Market Research', 'Analyze competitor trends', 2, 103, 40, 'Pending');
INSERT INTO tasks (task_id, title, description, priority, assigned_to, estimated_hours, status) VALUES (3, 'Employee Handbook', 'Update company policies', 3, 102, 15, 'Completed');
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20) DEFAULT 'Junior';
ALTER TABLE tasks ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(20);
UPDATE employees SET seniority_level = 'Senior' WHERE salary > 90000;
UPDATE tasks SET internal_code = 'TASK-001' WHERE task_id = 1;
UPDATE tasks SET internal_code = 'TASK-002' WHERE task_id = 2;
UPDATE tasks SET internal_code = 'TASK-003' WHERE task_id = 3;
UPDATE departments SET tax_id = 'TX-1001' WHERE dept_id = 1;
UPDATE departments SET tax_id = 'TX-1002' WHERE dept_id = 2;
UPDATE departments SET tax_id = 'TX-1003' WHERE dept_id = 3;
UPDATE project_assignments SET phase = 'Phase 1' WHERE assignment_id = 1;
UPDATE project_assignments SET phase = 'Phase 2' WHERE assignment_id = 2;
UPDATE project_assignments SET phase = 'Phase 3' WHERE assignment_id = 3;
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_assignments ALTER COLUMN is_billable SET DEFAULT TRUE;
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Remote';
ALTER TABLE employees ALTER COLUMN performance_rating SET DEFAULT 3;
ALTER TABLE tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_assignments ALTER COLUMN billing_rate SET DEFAULT 0;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE tasks ADD COLUMN manager_review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
UPDATE employees SET emergency_contact = 'Unknown';
UPDATE tasks SET manager_review_required = TRUE WHERE priority = 1;
UPDATE departments SET is_active = TRUE;
UPDATE project_assignments SET notes = 'Standard assignment';
ALTER TABLE employees RENAME COLUMN email TO contact_email;
ALTER TABLE tasks RENAME COLUMN title TO task_name;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE project_assignments RENAME COLUMN role_name TO project_role;
ALTER TABLE employees ADD COLUMN last_updated_by VARCHAR(50) DEFAULT 'System';
ALTER TABLE tasks ADD COLUMN created_by VARCHAR(50) DEFAULT 'System';
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_by VARCHAR(50);
UPDATE employees SET last_updated_by = 'Migration Script';
UPDATE tasks SET created_by = 'Migration Script';
UPDATE departments SET head_of_dept = 101 WHERE dept_id = 1;
UPDATE departments SET head_of_dept = 103 WHERE dept_id = 2;
UPDATE departments SET head_of_dept = 102 WHERE dept_id = 3;
UPDATE project_assignments SET assigned_by = 'Manager';
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_assignments ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE departments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN tags VARCHAR(255);
UPDATE employees SET passport_number = 'N/A';
UPDATE tasks SET archived = FALSE;
UPDATE departments SET phone_number = '555-0100';
UPDATE project_assignments SET tags = 'General';
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50) DEFAULT 'North';
ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER DEFAULT 0;
UPDATE employees SET timezone = 'UTC';
UPDATE tasks SET dependency_task_id = NULL;
UPDATE departments SET region = 'North';
UPDATE project_assignments SET hours_logged = 0;
ALTER TABLE employees ADD COLUMN profile_picture_path VARCHAR(255);
ALTER TABLE tasks ADD COLUMN audit_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN capacity INTEGER DEFAULT 100;
ALTER TABLE project_assignments ADD COLUMN priority_label VARCHAR(20);
UPDATE employees SET profile_picture_path = '/dev/null';
UPDATE tasks SET audit_id = 'A001';
UPDATE departments SET capacity = 100;
UPDATE project_assignments SET priority_label = 'Normal';
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE tasks ADD COLUMN error_log TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(100);
UPDATE employees SET blood_type = 'O+';
UPDATE tasks SET error_log = 'None';
UPDATE departments SET floor_number = 1;
UPDATE project_assignments SET client_name = 'Internal';