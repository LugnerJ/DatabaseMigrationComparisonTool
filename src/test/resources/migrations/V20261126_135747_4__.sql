DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget_allocation DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary DECIMAL(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    task_name VARCHAR(200),
    priority INT,
    deadline DATE,
    assigned_to INT REFERENCES employees(emp_id),
    status VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    project_code VARCHAR(20),
    hours_allocated INT,
    start_date DATE,
    end_date DATE
);

INSERT INTO departments (dept_id, dept_name, location_code, budget_allocation) VALUES (1, 'Engineering', 'NYC', 500000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_allocation) VALUES (2, 'Sales', 'SFO', 300000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@example.com', 1, '2020-01-15', 85000.00, 'Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob@example.com', 1, '2021-03-22', 92000.00, 'Lead Dev');
INSERT INTO tasks (task_id, task_name, priority, deadline, assigned_to, status) VALUES (5001, 'Database Migration', 1, '2024-12-31', 101, 'Open');
INSERT INTO tasks (task_id, task_name, priority, deadline, assigned_to, status) VALUES (5002, 'Security Audit', 2, '2024-11-15', 102, 'InProgress');
INSERT INTO project_assignments (assignment_id, emp_id, project_code, hours_allocated, start_date) VALUES (1001, 101, 'PROJ-A', 40, '2024-01-01');
INSERT INTO project_assignments (assignment_id, emp_id, project_code, hours_allocated, start_date) VALUES (1002, 102, 'PROJ-B', 80, '2024-02-01');

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sub_task_id INT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN project_manager_id INT;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET DEFAULT 0;
ALTER TABLE employees ADD COLUMN performance_rating INT;
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE tasks ADD COLUMN actual_hours INT;
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_date DATE;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE tasks ADD COLUMN completion_percentage INT;
ALTER TABLE departments ADD COLUMN division_head VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE project_assignments ADD COLUMN status_update TEXT;
ALTER TABLE employees ADD COLUMN remote_work_eligible BOOLEAN;
ALTER TABLE departments ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN severity_index INT;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE employees ADD COLUMN bonus_percentage DECIMAL(5, 2);
ALTER TABLE departments ADD COLUMN physical_address TEXT;
ALTER TABLE tasks ADD COLUMN recurring_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN client_reference VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_id INT;
ALTER TABLE tasks ADD COLUMN reviewer_id INT;
ALTER TABLE project_assignments ADD COLUMN milestone_date DATE;
ALTER TABLE employees ADD COLUMN login_attempts INT;
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE tasks ADD COLUMN reference_url VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN billable_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN timezone VARCHAR(50);
ALTER TABLE tasks ADD COLUMN milestone_id INT;
ALTER TABLE project_assignments ADD COLUMN total_budget DECIMAL(15, 2);