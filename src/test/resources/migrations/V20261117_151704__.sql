DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS employee_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    head_of_department VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    office_location VARCHAR(255),
    cost_center_code VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    job_title VARCHAR(100),
    salary INTEGER,
    phone_number VARCHAR(20),
    manager_id INTEGER REFERENCES employees(id),
    is_contractor BOOLEAN DEFAULT FALSE,
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    budget_allocated INTEGER,
    status VARCHAR(50),
    priority_level INTEGER,
    client_name VARCHAR(255),
    project_lead_id INTEGER REFERENCES employees(id),
    is_confidential BOOLEAN DEFAULT FALSE,
    milestone_count INTEGER DEFAULT 0,
    technical_stack TEXT,
    documentation_url VARCHAR(512),
    archive_status BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_date DATE DEFAULT CURRENT_DATE,
    hours_allocated_weekly INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_employee_id INTEGER REFERENCES employees(id),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    verification_required BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO employee_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN secondary_manager_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN regional_headquarters VARCHAR(100);
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE departments ADD COLUMN audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE departments ADD COLUMN primary_vendor_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN access_level INTEGER;
ALTER TABLE departments ADD COLUMN documentation_path TEXT;

ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_identification_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN military_service_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN commute_distance_miles NUMERIC(10,2);

ALTER TABLE projects ADD COLUMN methodology_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN software_license_key VARCHAR(100);
ALTER TABLE projects ADD COLUMN hardware_requirements TEXT;
ALTER TABLE projects ADD COLUMN total_man_hours_forecast INTEGER;
ALTER TABLE projects ADD COLUMN risk_factor_rating INTEGER;
ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN cloud_infrastructure_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(50);
ALTER TABLE projects ADD COLUMN maintenance_start_date DATE;

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN bug_tracker_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN feedback_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN resource_dependency_ids TEXT;
ALTER TABLE project_tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;