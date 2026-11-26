DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS company_assets;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    task_name VARCHAR(500) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    priority INTEGER,
    due_date TIMESTAMP,
    description TEXT
);

CREATE TABLE employee_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    user_name VARCHAR(100),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE company_assets (
    asset_id SERIAL PRIMARY KEY,
    asset_name VARCHAR(255),
    serial_number VARCHAR(100),
    purchase_value NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_room_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(3);
ALTER TABLE employees ADD COLUMN parking_spot_number INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);

ALTER TABLE project_tasks ADD COLUMN estimated_hours DECIMAL(10,2);
ALTER TABLE project_tasks ADD COLUMN actual_hours DECIMAL(10,2);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN client_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN version_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN external_link TEXT;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(5);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN requires_security_clearance BOOLEAN;
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN project_capacity INTEGER;

ALTER TABLE company_assets ADD COLUMN maintenance_interval_days INTEGER;
ALTER TABLE company_assets ADD COLUMN last_maintenance_date DATE;
ALTER TABLE company_assets ADD COLUMN warranty_expiry_date DATE;
ALTER TABLE company_assets ADD COLUMN current_location_building VARCHAR(100);
ALTER TABLE company_assets ADD COLUMN assigned_employee_id INTEGER;
ALTER TABLE company_assets ADD COLUMN is_insured BOOLEAN;
ALTER TABLE company_assets ADD COLUMN category VARCHAR(50);
ALTER TABLE company_assets ADD COLUMN manufacturer VARCHAR(100);
ALTER TABLE company_assets ADD COLUMN model_number VARCHAR(100);
ALTER TABLE company_assets ADD COLUMN purchase_date DATE;

ALTER TABLE employee_projects ADD COLUMN budget_allocation NUMERIC(15,2);
ALTER TABLE employee_projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE employee_projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE employee_projects ADD COLUMN is_completed BOOLEAN;
ALTER TABLE employee_projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE employee_projects ADD COLUMN stakeholder_count INTEGER;
ALTER TABLE employee_projects ADD COLUMN primary_tech_stack TEXT;
ALTER TABLE employee_projects ADD COLUMN risk_assessment_rating VARCHAR(10);
ALTER TABLE employee_projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE employee_projects ADD COLUMN contract_id VARCHAR(50);