DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS data_analyst_user;
DROP USER IF EXISTS dev_team_user;

CREATE USER dev_team_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_code INT,
    manager_name VARCHAR(255),
    cost_center_id INT,
    hq_region VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address_line_1 VARCHAR(255),
    address_line_2 VARCHAR(255),
    city VARCHAR(100),
    state_province VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    is_remote BOOLEAN DEFAULT FALSE,
    employment_type VARCHAR(50),
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(20),
    social_security_number VARCHAR(20),
    bank_account_number VARCHAR(50),
    bank_routing_number VARCHAR(50),
    tax_filing_status VARCHAR(50),
    performance_rating INT,
    last_review_date DATE,
    years_of_experience INT,
    education_level VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    allocation_percentage NUMERIC(5, 2),
    role_on_project VARCHAR(100),
    is_billable BOOLEAN DEFAULT TRUE,
    project_code VARCHAR(50),
    priority_level INT,
    supervisor_id INT,
    notes TEXT,
    last_updated_by VARCHAR(100),
    estimated_hours INT,
    actual_hours INT,
    project_phase VARCHAR(50),
    client_name VARCHAR(255),
    contract_type VARCHAR(50),
    is_confidential BOOLEAN DEFAULT FALSE,
    risk_assessment_score INT,
    milestone_date DATE
);

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments TO dev_team_user;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_team_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO dev_team_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(100);
ALTER TABLE employees ADD COLUMN clearance_level INT;
ALTER TABLE employees ADD COLUMN office_building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_title VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_expiry DATE;
ALTER TABLE employees ADD COLUMN github_profile_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN linkedin_profile_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_relationship VARCHAR(100);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN cafeteria_access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_messenger_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_goals_text TEXT;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INT;
ALTER TABLE employees ADD COLUMN sick_days_accrued INT;
ALTER TABLE employees ADD COLUMN next_salary_review_date DATE;
ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN life_insurance_coverage_amount NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN stock_options_granted INT;
ALTER TABLE employees ADD COLUMN stock_options_vested INT;
ALTER TABLE employees ADD COLUMN union_membership_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN training_budget_annual NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN remote_office_allowance NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN computer_asset_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN cell_phone_number_work VARCHAR(20);
ALTER TABLE employees ADD COLUMN has_security_token BOOLEAN;
ALTER TABLE employees ADD COLUMN security_token_serial VARCHAR(50);
ALTER TABLE employees ADD COLUMN entry_badge_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN company_car_license_plate VARCHAR(20);
ALTER TABLE employees ADD COLUMN manager_employee_id INT;
ALTER TABLE employees ADD COLUMN mentor_employee_id INT;
ALTER TABLE employees ADD COLUMN mentor_start_date DATE;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN exit_interview_notes TEXT;
ALTER TABLE employees ADD COLUMN departure_reason VARCHAR(255);
ALTER TABLE employees ADD COLUMN rehire_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN personal_website_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN resume_file_path VARCHAR(500);
ALTER TABLE employees ADD COLUMN contract_signed_date DATE;
ALTER TABLE employees ADD COLUMN employment_agreement_version VARCHAR(20);
ALTER TABLE employees ADD COLUMN nda_signed_date DATE;
ALTER TABLE employees ADD COLUMN confidentiality_agreement_signed_date DATE;
ALTER TABLE employees ADD COLUMN equipment_return_date DATE;
ALTER TABLE employees ADD COLUMN final_paycheck_date DATE;
ALTER TABLE employees ADD COLUMN has_been_audited BOOLEAN;
ALTER TABLE employees ADD COLUMN audit_timestamp TIMESTAMP;
ALTER TABLE employees ADD COLUMN internal_notes_private TEXT;