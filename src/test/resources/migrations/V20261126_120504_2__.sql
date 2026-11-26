DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_city VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    performance_rating INTEGER,
    job_title VARCHAR(150),
    middle_name VARCHAR(100),
    phone_number VARCHAR(20),
    address_line1 TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100)
);
CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    priority_level INTEGER,
    assigned_date DATE,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    comments TEXT,
    category_code VARCHAR(50),
    last_updated_by VARCHAR(100),
    version_number INTEGER DEFAULT 1
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_code VARCHAR(50),
    start_date DATE,
    end_date DATE,
    role_assigned VARCHAR(100),
    allocation_percentage INTEGER,
    is_billable BOOLEAN,
    region_code VARCHAR(10),
    manager_id INTEGER,
    approval_status VARCHAR(50),
    notes TEXT
);
INSERT INTO departments (department_id, department_name, budget, location_city, is_active) VALUES (1, 'Engineering', 500000.00, 'Berlin', TRUE);
INSERT INTO departments (department_id, department_name, budget, location_city, is_active) VALUES (2, 'Sales', 250000.00, 'Munich', TRUE);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (101, 'Hans', 'Schmidt', 'hans.s@corp.com', 1, '2020-01-15', 75000.00, 'Developer');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (102, 'Anna', 'Mueller', 'anna.m@corp.com', 2, '2019-05-20', 68000.00, 'Sales Rep');
INSERT INTO employee_tasks (task_id, employee_id, task_description, priority_level, assigned_date, due_date, estimated_hours) VALUES (5001, 101, 'Refactor Auth Module', 1, '2023-10-01', '2023-10-15', 40);
INSERT INTO employee_tasks (task_id, employee_id, task_description, priority_level, assigned_date, due_date, estimated_hours) VALUES (5002, 102, 'Client Presentation', 2, '2023-10-02', '2023-10-05', 10);
INSERT INTO project_assignments (assignment_id, employee_id, project_code, start_date, role_assigned, allocation_percentage) VALUES (9001, 101, 'CLOUD_MIG', '2023-01-01', 'Backend Lead', 100);
INSERT INTO project_assignments (assignment_id, employee_id, project_code, start_date, role_assigned, allocation_percentage) VALUES (9002, 102, 'SALES_Q4', '2023-09-01', 'Lead Sales', 50);
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON employee_tasks TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
ALTER TABLE employees ADD COLUMN middle_initial CHAR(1);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN driving_license_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE employee_tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE employee_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_tasks ADD COLUMN review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_tasks ADD COLUMN peer_reviewer_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN audit_log_ref TEXT;
ALTER TABLE employee_tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE employee_tasks ADD COLUMN original_due_date DATE;
ALTER TABLE employee_tasks ADD COLUMN resubmission_count INTEGER DEFAULT 0;
ALTER TABLE employee_tasks ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN internal_rate_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN overhead_cost NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN travel_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN office_site_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN client_contact_name VARCHAR(150);
ALTER TABLE project_assignments ADD COLUMN client_contact_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN steering_committee_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_sponsor VARCHAR(150);
ALTER TABLE project_assignments ADD COLUMN closure_date DATE;
ALTER TABLE departments ADD COLUMN division_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN functional_area VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_building_number INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN primary_system_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN max_headcount INTEGER;
ALTER TABLE departments ADD COLUMN current_headcount INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN annual_review_month INTEGER;