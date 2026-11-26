DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS companies;
DROP USER IF EXISTS data_analyst_user;
DROP USER IF EXISTS app_service_user;

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    founded_year INTEGER,
    tax_identifier VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    hq_country VARCHAR(100),
    annual_revenue NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    department_name VARCHAR(100) NOT NULL,
    floor_number INTEGER,
    budget_limit NUMERIC(12, 2),
    manager_email VARCHAR(255)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(10, 2),
    performance_rating INTEGER,
    job_title VARCHAR(100),
    is_remote BOOLEAN DEFAULT FALSE,
    office_location VARCHAR(100),
    date_of_birth DATE
);

CREATE TABLE employee_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level VARCHAR(20),
    project_lead_id INTEGER REFERENCES employees(employee_id),
    total_budget NUMERIC(15, 2),
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES employee_projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status_label VARCHAR(50),
    assigned_to_employee INTEGER REFERENCES employees(employee_id),
    deadline TIMESTAMP,
    is_billable BOOLEAN DEFAULT TRUE,
    complexity_score INTEGER
);

CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON companies TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_service_user;

GRANT SELECT ON companies TO data_analyst_user;
GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON employee_projects TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN has_parking_permit BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_login_timestamp TIMESTAMP;
ALTER TABLE employees ADD COLUMN profile_bio TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN current_project_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN linkedin_profile_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN is_union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_phone_extension VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN secondary_emergency_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_fully_vaccinated BOOLEAN DEFAULT TRUE;

ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN resource_group_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN client_visible BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN sprint_identifier VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN required_skill_set TEXT;
ALTER TABLE project_tasks ADD COLUMN supervisor_approval_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feedback_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_resource_cost NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN actual_resource_cost NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN external_vendor_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(100);

ALTER TABLE companies ADD COLUMN website_url VARCHAR(500);
ALTER TABLE companies ADD COLUMN industry_sector VARCHAR(100);
ALTER TABLE companies ADD COLUMN stock_ticker_symbol VARCHAR(10);
ALTER TABLE companies ADD COLUMN registration_number VARCHAR(100);
ALTER TABLE companies ADD COLUMN head_office_address TEXT;
ALTER TABLE companies ADD COLUMN number_of_employees INTEGER;
ALTER TABLE companies ADD COLUMN primary_contact_name VARCHAR(255);
ALTER TABLE companies ADD COLUMN primary_contact_email VARCHAR(255);
ALTER TABLE companies ADD COLUMN credit_rating_score INTEGER;
ALTER TABLE companies ADD COLUMN fiscal_year_end_month INTEGER;
ALTER TABLE companies ADD COLUMN is_publicly_traded BOOLEAN DEFAULT FALSE;
ALTER TABLE companies ADD COLUMN legal_status VARCHAR(100);
ALTER TABLE companies ADD COLUMN parent_company_id INTEGER;
ALTER TABLE companies ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE companies ADD COLUMN primary_bank_name VARCHAR(255);
ALTER TABLE companies ADD COLUMN insurance_provider VARCHAR(255);
ALTER TABLE companies ADD COLUMN vat_number VARCHAR(50);
ALTER TABLE companies ADD COLUMN environmental_rating INTEGER;
ALTER TABLE companies ADD COLUMN social_impact_score INTEGER;
ALTER TABLE companies ADD COLUMN governance_index INTEGER;