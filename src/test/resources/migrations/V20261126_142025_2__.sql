DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS db_admin_user;
DROP USER IF EXISTS db_viewer_user;

CREATE USER db_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER db_viewer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    cost_center_code INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    office_floor INTEGER
);

CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    description TEXT,
    access_level INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_admin_role BOOLEAN DEFAULT FALSE,
    salary_multiplier FLOAT,
    max_approval_limit NUMERIC(15, 2),
    required_certification VARCHAR(255)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(50) NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    actual_spent NUMERIC(15, 2),
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    priority_level INTEGER,
    project_manager_id INTEGER,
    is_internal BOOLEAN DEFAULT TRUE,
    confidentiality_level VARCHAR(50),
    project_phase VARCHAR(50),
    review_date DATE,
    last_audit_result TEXT,
    archive_date DATE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id),
    role_id INTEGER REFERENCES roles(role_id),
    hire_date DATE NOT NULL,
    termination_date DATE,
    salary_base NUMERIC(15, 2),
    bonus_potential NUMERIC(15, 2),
    is_remote BOOLEAN DEFAULT FALSE,
    address_street VARCHAR(255),
    address_city VARCHAR(100),
    address_zip VARCHAR(20),
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(50),
    bank_account_number VARCHAR(100),
    ssn_hash VARCHAR(255),
    employee_status VARCHAR(50),
    performance_rating FLOAT,
    last_promotion_date DATE,
    manager_employee_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(100),
    start_date DATE,
    end_date DATE,
    allocation_percentage FLOAT,
    is_primary_assignment BOOLEAN DEFAULT TRUE,
    hours_billed INTEGER,
    assigned_by_user_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    task_notes TEXT,
    approval_status VARCHAR(50),
    last_modified_by VARCHAR(100)
);

GRANT SELECT, INSERT, UPDATE ON departments TO db_admin_user;
GRANT SELECT, INSERT, UPDATE ON roles TO db_admin_user;
GRANT SELECT, INSERT, UPDATE ON projects TO db_admin_user;
GRANT SELECT, INSERT, UPDATE ON employees TO db_admin_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO db_admin_user;
GRANT SELECT ON departments TO db_viewer_user;
GRANT SELECT ON roles TO db_viewer_user;
GRANT SELECT ON projects TO db_viewer_user;
GRANT SELECT ON employees TO db_viewer_user;
GRANT SELECT ON project_assignments TO db_viewer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN sponsor_department VARCHAR(255);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN regional_headquarters VARCHAR(255);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(255);
ALTER TABLE departments ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN public_contact_email VARCHAR(255);
ALTER TABLE roles ADD COLUMN seniority_grade INTEGER;
ALTER TABLE roles ADD COLUMN vacation_days_entitlement INTEGER;
ALTER TABLE roles ADD COLUMN training_budget_annual NUMERIC(15, 2);
ALTER TABLE roles ADD COLUMN travel_allowance_policy TEXT;
ALTER TABLE roles ADD COLUMN pension_plan_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN milestone_deadline DATE;
ALTER TABLE project_assignments ADD COLUMN equipment_issued_ids TEXT;
ALTER TABLE project_assignments ADD COLUMN security_access_codes TEXT;
ALTER TABLE project_assignments ADD COLUMN weekly_reporting_day VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN resource_dependency_notes TEXT;