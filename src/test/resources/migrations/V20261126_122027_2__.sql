DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS company_employees;
DROP USER IF EXISTS service_user_app;
DROP USER IF EXISTS reporting_user;

CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    established_date DATE,
    internal_code VARCHAR(50) UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_employees (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES company_departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary_grade INT,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address TEXT,
    city VARCHAR(100),
    zip_code VARCHAR(20),
    country VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    manager_id INT REFERENCES company_employees(id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT,
    budget_allocated NUMERIC(15, 2),
    client_name VARCHAR(255),
    notes TEXT,
    tags TEXT[]
);

CREATE TABLE project_categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE,
    description TEXT,
    parent_category_id INT REFERENCES project_categories(id),
    is_public BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES company_employees(id),
    role_name VARCHAR(100),
    joined_date DATE,
    weekly_hours INT,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assigned_employee_id INT REFERENCES company_employees(id),
    title VARCHAR(255),
    details TEXT,
    estimated_hours INT,
    actual_hours INT,
    due_date DATE,
    status VARCHAR(50),
    severity_level VARCHAR(20),
    completed_at TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_employees TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_categories TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_user_app;

GRANT SELECT ON company_departments TO reporting_user;
GRANT SELECT ON company_employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_categories TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;

ALTER TABLE company_employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE company_employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE company_employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE company_employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE company_employees ADD COLUMN social_security_number VARCHAR(50);
ALTER TABLE company_employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE company_employees ADD COLUMN birth_date DATE;
ALTER TABLE company_employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE company_employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE company_employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE company_employees ADD COLUMN linkedin_profile VARCHAR(500);
ALTER TABLE company_employees ADD COLUMN github_profile VARCHAR(500);
ALTER TABLE company_employees ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE company_employees ADD COLUMN slack_id VARCHAR(100);
ALTER TABLE company_employees ADD COLUMN workspace_floor INT;
ALTER TABLE company_employees ADD COLUMN office_desk_number VARCHAR(20);
ALTER TABLE company_employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE company_employees ADD COLUMN health_insurance_id VARCHAR(100);
ALTER TABLE company_employees ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE company_employees ADD COLUMN performance_rating INT;
ALTER TABLE company_employees ADD COLUMN years_of_experience INT;
ALTER TABLE company_employees ADD COLUMN highest_degree VARCHAR(255);
ALTER TABLE company_employees ADD COLUMN graduation_year INT;
ALTER TABLE company_employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE company_employees ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE company_employees ADD COLUMN tertiary_skill VARCHAR(100);
ALTER TABLE company_employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE company_employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE company_employees ADD COLUMN equipment_issued TEXT;
ALTER TABLE company_employees ADD COLUMN training_completed TEXT;
ALTER TABLE company_employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE company_employees ADD COLUMN exit_interview_date DATE;
ALTER TABLE company_employees ADD COLUMN reason_for_leaving TEXT;
ALTER TABLE company_employees ADD COLUMN bank_account_number VARCHAR(100);
ALTER TABLE company_employees ADD COLUMN bank_name VARCHAR(255);
ALTER TABLE company_employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE company_employees ADD COLUMN retirement_fund_id VARCHAR(100);
ALTER TABLE company_employees ADD COLUMN probation_end_date DATE;
ALTER TABLE company_employees ADD COLUMN next_review_date DATE;
ALTER TABLE company_employees ADD COLUMN contractual_hours_per_week INT;
ALTER TABLE company_employees ADD COLUMN vacation_days_entitlement INT;
ALTER TABLE company_employees ADD COLUMN sick_days_entitlement INT;
ALTER TABLE company_employees ADD COLUMN office_access_card_id VARCHAR(100);
ALTER TABLE company_employees ADD COLUMN badge_color VARCHAR(50);
ALTER TABLE company_employees ADD COLUMN is_union_representative BOOLEAN DEFAULT FALSE;
ALTER TABLE company_employees ADD COLUMN special_accommodations TEXT;
ALTER TABLE company_employees ADD COLUMN commute_type VARCHAR(50);
ALTER TABLE company_employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE company_employees ADD COLUMN employee_id_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_internal_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(100);
ALTER TABLE projects ADD COLUMN hosting_environment VARCHAR(100);
ALTER TABLE projects ADD COLUMN database_engine VARCHAR(100);
ALTER TABLE projects ADD COLUMN server_region VARCHAR(100);
ALTER TABLE projects ADD COLUMN backup_frequency VARCHAR(50);
ALTER TABLE projects ADD COLUMN disaster_recovery_plan TEXT;
ALTER TABLE projects ADD COLUMN security_clearance_required VARCHAR(50);
ALTER TABLE projects ADD COLUMN quality_assurance_lead_id INT;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN steering_committee_names TEXT;
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(10);
ALTER TABLE projects ADD COLUMN payment_terms TEXT;
ALTER TABLE projects ADD COLUMN milestone_count INT;
ALTER TABLE projects ADD COLUMN sprint_length_days INT;
ALTER TABLE projects ADD COLUMN continuous_integration_tool VARCHAR(100);
ALTER TABLE projects ADD COLUMN containerization_type VARCHAR(100);
ALTER TABLE projects ADD COLUMN monitoring_tool VARCHAR(100);
ALTER TABLE projects ADD COLUMN logging_framework VARCHAR(100);
ALTER TABLE projects ADD COLUMN ticketing_system_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN wiki_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN development_methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN test_coverage_target INT;
ALTER TABLE projects ADD COLUMN production_ready BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN compliance_standards TEXT;
ALTER TABLE projects ADD COLUMN maintenance_start_date DATE;
ALTER TABLE projects ADD COLUMN support_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_logo_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN internal_wiki_page VARCHAR(500);
ALTER TABLE projects ADD COLUMN total_budget_spent NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE projects ADD COLUMN last_audit_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN archivation_date DATE;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN owner_id INT;
ALTER TABLE projects ADD COLUMN team_capacity_units INT;
ALTER TABLE projects ADD COLUMN preferred_sprint_day VARCHAR(20);
ALTER TABLE projects ADD COLUMN timezone_requirement VARCHAR(100);
ALTER TABLE projects ADD COLUMN language_localization TEXT;
ALTER TABLE projects ADD COLUMN external_partners TEXT;
ALTER TABLE projects ADD COLUMN intellectual_property_status VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE projects ADD COLUMN security_audit_date DATE;
ALTER TABLE projects ADD COLUMN legal_clearance_date DATE;
ALTER TABLE projects ADD COLUMN feedback_score DECIMAL(3, 2);
ALTER TABLE projects ADD COLUMN project_type_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_active_for_tracking BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN reporting_frequency VARCHAR(50);
ALTER TABLE projects ADD COLUMN primary_contact_person VARCHAR(255);