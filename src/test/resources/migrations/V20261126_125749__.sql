DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS department_assets;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation DECIMAL(12, 2),
    established_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    contact_email VARCHAR(255),
    internal_code VARCHAR(50),
    notes TEXT
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    hire_date DATE,
    department_id INTEGER,
    job_title VARCHAR(100),
    salary DECIMAL(12, 2),
    is_full_time BOOLEAN,
    ssn_hash VARCHAR(64),
    emergency_contact VARCHAR(255)
);
CREATE TABLE department_assets (
    asset_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    asset_name VARCHAR(255),
    purchase_cost DECIMAL(12, 2),
    asset_type VARCHAR(50),
    serial_number VARCHAR(100),
    acquisition_date DATE
);
CREATE TABLE employee_details (
    detail_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    years_of_experience INTEGER,
    education_level VARCHAR(100),
    previous_company VARCHAR(255),
    preferred_language VARCHAR(50),
    office_desk_number INTEGER,
    has_security_clearance BOOLEAN
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    start_date DATE,
    estimated_end_date DATE,
    actual_end_date DATE,
    is_project_complete BOOLEAN,
    priority_level INTEGER,
    assigned_by VARCHAR(100),
    billing_rate DECIMAL(10, 2)
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;
GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON department_assets TO data_analyst_user;
GRANT SELECT ON employee_details TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS created_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS audit_user VARCHAR(100);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS compliance_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS risk_score INTEGER;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS visa_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS nationality VARCHAR(100);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS performance_rating DECIMAL(3, 2);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS primary_skill VARCHAR(100);
ALTER TABLE department_assets ADD COLUMN IF NOT EXISTS depreciation_rate DECIMAL(5, 4);
ALTER TABLE department_assets ADD COLUMN IF NOT EXISTS current_value DECIMAL(12, 2);
ALTER TABLE department_assets ADD COLUMN IF NOT EXISTS maintenance_due_date DATE;
ALTER TABLE department_assets ADD COLUMN IF NOT EXISTS vendor_name VARCHAR(255);
ALTER TABLE department_assets ADD COLUMN IF NOT EXISTS warranty_expiry DATE;
ALTER TABLE employee_details ADD COLUMN IF NOT EXISTS certification_list TEXT;
ALTER TABLE employee_details ADD COLUMN IF NOT EXISTS github_profile_url VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN IF NOT EXISTS linkedin_profile_url VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN IF NOT EXISTS personal_bio TEXT;
ALTER TABLE employee_details ADD COLUMN IF NOT EXISTS hobbies_list TEXT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS project_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS sprint_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS jira_ticket_link VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS resource_allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS tech_stack_primary VARCHAR(100);
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 5000000.00, '2020-01-01', TRUE, 'John Doe', 'eng@corp.com', 'ENG01', 'Primary Tech Dept', '2023-01-01', '2023-01-01', 'admin', TRUE, 5);
INSERT INTO employees VALUES (101, 'Jane', 'Smith', '2021-05-15', 1, 'Software Engineer', 95000.00, TRUE, 'XYZ123', 'Emergency Person');
INSERT INTO department_assets VALUES (5001, 1, 'Server Rack 1', 15000.00, 'Hardware', 'SR-9988', '2021-06-01');
INSERT INTO employee_details VALUES (9001, 101, 5, 'Masters', 'TechCorp', 'English', 101, TRUE);
INSERT INTO project_assignments VALUES (8001, 101, 'Cloud Migration', '2023-02-01', '2023-12-01', NULL, FALSE, 1, 'Manager X', 150.00);