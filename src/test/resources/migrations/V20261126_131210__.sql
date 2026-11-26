DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_metrics;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS company_projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS data_analyst_user;

CREATE ROLE manager_role;
CREATE ROLE data_analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(50),
    established_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code CHAR(10),
    manager_id INTEGER,
    headquarters_address TEXT,
    contact_email VARCHAR(255)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    is_full_time BOOLEAN,
    ssn_hash VARCHAR(64),
    emergency_contact VARCHAR(255),
    office_cubicle VARCHAR(20)
);

CREATE TABLE company_projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    project_lead_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER,
    funding_source VARCHAR(100),
    project_phase VARCHAR(50),
    target_market VARCHAR(100),
    estimated_revenue NUMERIC(15, 2),
    is_internal_only BOOLEAN
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES company_projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    hours_allocated INTEGER,
    start_date DATE,
    completion_status VARCHAR(50),
    supervisor_id INTEGER REFERENCES employees(employee_id),
    assignment_type VARCHAR(50),
    is_billable BOOLEAN,
    comments TEXT
);

CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    resource_name VARCHAR(255),
    acquisition_cost INTEGER,
    warranty_expiry DATE,
    maintenance_interval_days INTEGER,
    last_service_date DATE,
    serial_number VARCHAR(100),
    manufacturer VARCHAR(100),
    is_digital BOOLEAN
);

CREATE TABLE employee_performance_metrics (
    metric_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    efficiency_score INTEGER,
    communication_score INTEGER,
    technical_skill_score INTEGER,
    manager_notes TEXT,
    review_cycle_period VARCHAR(20),
    reviewer_employee_id INTEGER REFERENCES employees(employee_id),
    bonus_eligible BOOLEAN,
    attendance_rating INTEGER
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_projects TO manager_role;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN certifications_held TEXT;
ALTER TABLE employees ADD COLUMN language_skills TEXT;

ALTER TABLE departments ADD COLUMN regional_office_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE departments ADD COLUMN total_staff_count INTEGER;
ALTER TABLE departments ADD COLUMN primary_technology_stack TEXT;
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE departments ADD COLUMN requires_security_badge BOOLEAN;
ALTER TABLE departments ADD COLUMN public_facing_site_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_wiki_link VARCHAR(255);

ALTER TABLE company_projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE company_projects ADD COLUMN project_manager_phone VARCHAR(20);
ALTER TABLE company_projects ADD COLUMN cloud_infrastructure_provider VARCHAR(50);
ALTER TABLE company_projects ADD COLUMN devops_pipeline_url VARCHAR(255);
ALTER TABLE company_projects ADD COLUMN source_code_repository VARCHAR(255);
ALTER TABLE company_projects ADD COLUMN expected_uptime_percentage NUMERIC(5, 2);
ALTER TABLE company_projects ADD COLUMN external_contractor_name VARCHAR(255);
ALTER TABLE company_projects ADD COLUMN legal_compliance_check BOOLEAN;
ALTER TABLE company_projects ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE company_projects ADD COLUMN project_summary TEXT;

ALTER TABLE project_assignments ADD COLUMN skill_level_required INTEGER;
ALTER TABLE project_assignments ADD COLUMN equipment_issued TEXT;
ALTER TABLE project_assignments ADD COLUMN software_access_granted TEXT;
ALTER TABLE project_assignments ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN remote_work_permitted BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN security_token_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN incident_report_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_deadline TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN daily_standup_time TIME;
ALTER TABLE project_assignments ADD COLUMN mentor_assigned_id INTEGER REFERENCES employees(employee_id);