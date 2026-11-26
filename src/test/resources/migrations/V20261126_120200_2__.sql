DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS data_analyst_user;
DROP USER IF EXISTS dev_user;
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code INTEGER,
    manager_id INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    job_role VARCHAR(50),
    is_full_time BOOLEAN,
    phone_number VARCHAR(20)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_code VARCHAR(50),
    start_date DATE,
    end_date DATE,
    hours_allocated INTEGER,
    task_priority INTEGER,
    comments TEXT
);
GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;
GRANT ALL PRIVILEGES ON TABLE departments TO dev_user;
GRANT ALL PRIVILEGES ON TABLE employees TO dev_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO dev_user;
INSERT INTO departments (dept_id, dept_name, budget, location_code, manager_id) VALUES (1, 'Engineering', 500000.00, 101, 10);
INSERT INTO departments (dept_id, dept_name, budget, location_code, manager_id) VALUES (2, 'Marketing', 250000.00, 102, 11);
INSERT INTO departments (dept_id, dept_name, budget, location_code, manager_id) VALUES (3, 'HR', 100000.00, 103, 12);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_role, is_full_time) VALUES (10, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000.00, 1, 'Manager', TRUE);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_role, is_full_time) VALUES (11, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 80000.00, 2, 'Lead', TRUE);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_role, is_full_time) VALUES (12, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 75000.00, 3, 'Specialist', TRUE);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_role, is_full_time) VALUES (13, 'David', 'Wilson', 'david@company.com', '2022-06-01', 60000.00, 1, 'Dev', TRUE);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_role, is_full_time) VALUES (14, 'Eve', 'Davis', 'eve@company.com', '2023-01-10', 55000.00, 1, 'Intern', FALSE);
INSERT INTO project_assignments (assignment_id, emp_id, project_code, start_date, end_date, hours_allocated, task_priority) VALUES (101, 13, 'PRJ-001', '2023-02-01', '2023-12-31', 120, 1);
INSERT INTO project_assignments (assignment_id, emp_id, project_code, start_date, end_date, hours_allocated, task_priority) VALUES (102, 14, 'PRJ-002', '2023-03-01', '2023-09-30', 80, 2);
INSERT INTO project_assignments (assignment_id, emp_id, project_code, start_date, end_date, hours_allocated, task_priority) VALUES (103, 10, 'PRJ-001', '2023-01-01', '2023-12-31', 200, 1);
INSERT INTO project_assignments (assignment_id, emp_id, project_code, start_date, end_date, hours_allocated, task_priority) VALUES (104, 11, 'PRJ-003', '2023-04-01', '2024-04-01', 150, 3);
INSERT INTO project_assignments (assignment_id, emp_id, project_code, start_date, end_date, hours_allocated, task_priority) VALUES (105, 12, 'PRJ-004', '2023-05-01', '2023-11-01', 50, 2);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN residential_address TEXT;
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN risk_factor INTEGER;
ALTER TABLE project_assignments ADD COLUMN client_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN status_label VARCHAR(30);
ALTER TABLE project_assignments ADD COLUMN internal_review_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE departments ADD COLUMN annual_review_month INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE departments ADD COLUMN secondary_contact_email VARCHAR(255)