DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(50),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    office_floor INTEGER,
    contact_email VARCHAR(255),
    cost_center_code VARCHAR(20)
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100),
    salary_grade INTEGER,
    phone_number VARCHAR(30),
    emergency_contact VARCHAR(255),
    is_full_time BOOLEAN DEFAULT TRUE,
    remote_work_allowed BOOLEAN DEFAULT FALSE,
    years_of_experience INTEGER,
    performance_rating NUMERIC(3, 2),
    termination_date DATE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    estimated_end_date DATE,
    priority_level VARCHAR(20),
    assigned_department_id INTEGER REFERENCES departments(department_id),
    total_budget NUMERIC(18, 2),
    project_lead_id INTEGER REFERENCES employees(employee_id),
    status_code VARCHAR(10),
    description TEXT,
    is_confidential BOOLEAN DEFAULT FALSE,
    tags VARCHAR(500),
    audit_log_reference VARCHAR(100),
    compliance_required BOOLEAN DEFAULT FALSE,
    archived_date TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to_employee_id INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours NUMERIC(8, 2),
    actual_hours NUMERIC(8, 2),
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER,
    priority_order INTEGER,
    notes TEXT,
    dependency_task_id INTEGER,
    created_by_user VARCHAR(100),
    updated_at TIMESTAMP,
    is_billable BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    start_date DATE,
    end_date DATE,
    hourly_rate NUMERIC(10, 2),
    allocation_percentage NUMERIC(5, 2),
    is_lead BOOLEAN DEFAULT FALSE,
    security_clearance_level INTEGER,
    approver_name VARCHAR(255),
    work_location VARCHAR(100),
    contract_type VARCHAR(50),
    payroll_id VARCHAR(50),
    extra_notes TEXT
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;
INSERT INTO departments VALUES (1, 'Engineering', 'LOC-01', 500000.00, CURRENT_TIMESTAMP, TRUE, 'Alice Smith', 2, 'eng@company.com', 'CC-001');
INSERT INTO departments VALUES (2, 'Marketing', 'LOC-02', 250000.00, CURRENT_TIMESTAMP, TRUE, 'Bob Jones', 1, 'mkt@company.com', 'CC-002');
INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@company.com', '2020-01-15', 1, 'Lead Engineer', 5, '555-0101', 'Jane Doe', TRUE, TRUE, 10, 4.80, NULL);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@company.com', '2021-03-22', 1, 'Junior Developer', 2, '555-0102', 'John Smith', TRUE, TRUE, 2, 4.20, NULL);
INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'High', 1, 100000.00, 101, 'ACTIVE', 'Migrate on-prem servers to cloud.', FALSE, 'cloud,aws,migration', 'REF-001', TRUE, NULL);
INSERT INTO project_tasks VALUES (5001, 1, 'Setup VPC', 102, '2023-02-01', 40.0, 38.5, TRUE, 100, 1, 'Initial network configuration', NULL, 'system', CURRENT_TIMESTAMP, TRUE);
INSERT INTO project_assignments VALUES (9001, 1, 101, 'Lead Architect', '2023-01-01', NULL, 150.00, 100.00, TRUE, 3, 'Management', 'Remote', 'Full-time', 'PAY-001', 'No notes');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN approved_by_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address VARCHAR(255);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_role_code VARCHAR(10);