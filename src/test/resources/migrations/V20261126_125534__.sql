DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS department_assets;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_locations;
DROP TABLE IF EXISTS authentication_logs;
DROP TABLE IF EXISTS user_profiles;
DROP USER IF EXISTS admin_svc;
DROP USER IF EXISTS audit_svc;

CREATE TABLE company_locations (
    location_id INTEGER PRIMARY KEY,
    location_name VARCHAR(255) NOT NULL,
    country_code CHAR(2),
    region_name VARCHAR(100),
    latitude NUMERIC(10, 6),
    longitude NUMERIC(10, 6),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    location_id INTEGER REFERENCES company_locations(location_id),
    dept_name VARCHAR(255) NOT NULL,
    manager_name VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    department_code VARCHAR(50) UNIQUE,
    cost_center_id VARCHAR(50),
    is_operational BOOLEAN
);

CREATE TABLE department_assets (
    asset_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    asset_type VARCHAR(100),
    purchase_date DATE,
    acquisition_cost NUMERIC(15, 2),
    serial_number VARCHAR(255),
    status VARCHAR(50)
);

CREATE TABLE employee_records (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_grade INTEGER,
    employee_type VARCHAR(50),
    contact_phone VARCHAR(50)
);

CREATE TABLE employee_performance (
    review_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_records(emp_id),
    review_date DATE,
    rating_score INTEGER,
    reviewer_name VARCHAR(255),
    comments TEXT,
    development_plan_required BOOLEAN
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_records(emp_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    hours_allocated INTEGER,
    project_status VARCHAR(50)
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE,
    email_address VARCHAR(255),
    last_login_date TIMESTAMP,
    is_locked BOOLEAN DEFAULT FALSE,
    account_created DATE
);

CREATE TABLE authentication_logs (
    log_id INTEGER PRIMARY KEY,
    user_id INTEGER REFERENCES user_profiles(user_id),
    attempt_time TIMESTAMP,
    source_ip VARCHAR(45),
    status VARCHAR(20),
    attempt_count INTEGER
);

CREATE USER admin_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON company_locations TO admin_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_assets TO admin_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_records TO admin_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_performance TO admin_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO admin_svc;
GRANT SELECT ON company_locations TO audit_svc;
GRANT SELECT ON departments TO audit_svc;
GRANT SELECT ON department_assets TO audit_svc;
GRANT SELECT ON employee_records TO audit_svc;
GRANT SELECT ON employee_performance TO audit_svc;
GRANT SELECT ON project_assignments TO audit_svc;
GRANT SELECT ON authentication_logs TO audit_svc;

ALTER TABLE company_locations ADD COLUMN internal_reference_id VARCHAR(100);
ALTER TABLE company_locations ADD COLUMN primary_contact_person VARCHAR(255);
ALTER TABLE company_locations ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN headcount_target INTEGER;
ALTER TABLE department_assets ADD COLUMN maintenance_schedule_months INTEGER;
ALTER TABLE department_assets ADD COLUMN manufacturer VARCHAR(255);
ALTER TABLE department_assets ADD COLUMN warranty_expiry DATE;
ALTER TABLE employee_records ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN medical_clearance_date DATE;
ALTER TABLE employee_records ADD COLUMN citizenship_status VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN self_assessment_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN peer_feedback_summary TEXT;
ALTER TABLE employee_performance ADD COLUMN goal_alignment_percentage NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN password_last_reset TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE authentication_logs ADD COLUMN browser_info TEXT;
ALTER TABLE authentication_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE authentication_logs ADD COLUMN device_type VARCHAR(50);