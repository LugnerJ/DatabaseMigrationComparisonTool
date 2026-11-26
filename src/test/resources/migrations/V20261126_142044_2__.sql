DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS locations;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE locations (
    location_id SERIAL PRIMARY KEY,
    city VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20),
    latitude NUMERIC(10, 8),
    longitude NUMERIC(11, 8),
    region VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(150) NOT NULL,
    location_id INTEGER REFERENCES locations(location_id),
    budget NUMERIC(15, 2),
    head_count_limit INTEGER,
    dept_code CHAR(5) UNIQUE,
    manager_name VARCHAR(100),
    established_date DATE,
    is_operational BOOLEAN DEFAULT TRUE,
    notes TEXT
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    job_title VARCHAR(100),
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20),
    work_phone VARCHAR(20),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    contract_type VARCHAR(50)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    allocation_percentage INTEGER,
    role_description TEXT,
    priority_level INTEGER,
    is_billable BOOLEAN,
    client_name VARCHAR(200)
);
CREATE TABLE employee_performance (
    review_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE NOT NULL,
    rating INTEGER,
    comments TEXT,
    reviewer_id INTEGER REFERENCES employees(emp_id),
    goals_achieved BOOLEAN,
    improvement_areas TEXT,
    bonus_eligible BOOLEAN
);
CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    resource_type VARCHAR(50),
    quantity INTEGER,
    acquisition_date DATE,
    depreciation_rate NUMERIC(5, 2),
    maintenance_schedule VARCHAR(255),
    is_assigned BOOLEAN
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT ON project_assignments TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN office_building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN full_time_equivalent NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_audit_required BOOLEAN;
ALTER TABLE departments ADD COLUMN compliance_officer_id INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE departments ADD COLUMN secondary_location_id INTEGER;
ALTER TABLE departments ADD COLUMN project_management_software VARCHAR(50);
ALTER TABLE departments ADD COLUMN vendor_contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN policy_document_link TEXT;
ALTER TABLE project_assignments ADD COLUMN milestone_date_1 DATE;
ALTER TABLE project_assignments ADD COLUMN milestone_date_2 DATE;
ALTER TABLE project_assignments ADD COLUMN milestone_date_3 DATE;
ALTER TABLE project_assignments ADD COLUMN project_manager_emp_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN total_budget_allocated NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN self_assessment_text TEXT;
ALTER TABLE employee_performance ADD COLUMN peer_review_count INTEGER;
ALTER TABLE employee_performance ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE employee_performance ADD COLUMN next_review_date DATE;
ALTER TABLE employee_performance ADD COLUMN certification_acquired VARCHAR(255);
ALTER TABLE employee_performance ADD COLUMN development_plan_status VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN mentor_assigned_emp_id INTEGER;
ALTER TABLE locations ADD COLUMN floor_number INTEGER;
ALTER TABLE locations ADD COLUMN parking_available BOOLEAN;
ALTER TABLE locations ADD COLUMN building_security_id VARCHAR(50);
ALTER TABLE locations ADD COLUMN hvac_maintenance_date DATE;
ALTER TABLE locations ADD COLUMN network_bandwidth_mbps INTEGER;
ALTER TABLE locations ADD COLUMN wifi_ssid VARCHAR(100);
ALTER TABLE locations ADD COLUMN emergency_exit_plan_code VARCHAR(20)