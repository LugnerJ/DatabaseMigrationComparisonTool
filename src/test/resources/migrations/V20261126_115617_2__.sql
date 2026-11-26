DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50),
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    manager_id INTEGER REFERENCES employees(emp_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER,
    budget_allocated INTEGER,
    client_name VARCHAR(100)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_name VARCHAR(200),
    description TEXT,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_level INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice.smith@company.com', 1, '2020-01-15', 85000, 'Lead Engineer', TRUE);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob.jones@company.com', 2, '2021-03-22', 65000, 'Marketing Specialist', TRUE);

INSERT INTO projects VALUES (1, 'Alpha Pipeline', 101, '2023-01-01', '2023-12-31', 'Active', 1, 100000, 'Client X');
INSERT INTO projects VALUES (2, 'Beta Campaign', 101, '2023-06-01', '2024-06-01', 'Planning', 2, 50000, 'Client Y');

INSERT INTO project_members VALUES (1, 101, 'Manager');
INSERT INTO project_members VALUES (2, 102, 'Contributor');

INSERT INTO project_tasks VALUES (1, 1, 101, 'Design Database', 'Create schema for pipeline', '2023-02-01', TRUE, 40, 35, 1);
INSERT INTO project_tasks VALUES (2, 1, 101, 'API Integration', 'Connect internal services', '2023-03-01', FALSE, 80, 0, 2);
INSERT INTO project_tasks VALUES (3, 2, 102, 'Social Media Setup', 'Launch ad campaign', '2023-07-01', FALSE, 20, 0, 1);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN badge_number INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot VARCHAR(10);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN remote_access BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN password_reset_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN current_project_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN yearly_bonus NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN education_degree VARCHAR(100);
ALTER TABLE employees ADD COLUMN university_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN military_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN disability_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN veteran_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN ethnicity VARCHAR(50);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN travel_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_from_home_days INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(50);
ALTER TABLE employees ADD COLUMN life_insurance_amount INTEGER;
ALTER TABLE employees ADD COLUMN retirement_contribution_pct NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN tax_withholding_allowances INTEGER;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN routing_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN salary_review_date DATE;
ALTER TABLE employees ADD COLUMN next_promotion_date DATE;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN disciplinary_record TEXT;
ALTER TABLE employees ADD COLUMN training_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN mentor_id INTEGER;
ALTER TABLE employees ADD COLUMN peer_review_score NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN security_clearance_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_security_training DATE;
ALTER TABLE employees ADD COLUMN ip_address_whitelist TEXT;
ALTER TABLE employees ADD COLUMN hardware_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN company_car_issued BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN shoe_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN blood_donor BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN organ_donor BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN social_media_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_website VARCHAR(200);
ALTER TABLE employees ADD COLUMN blog_url VARCHAR(200);
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(20);
ALTER TABLE employees ADD COLUMN accessibility_needs TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN fitness_program_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN gym_membership_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN commuter_benefit_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN bicycle_program_enrolled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN shuttle_service_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN desk_location_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN mailbox_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN printer_access_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN visitor_badge_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_permit_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN library_access_level INTEGER;
ALTER TABLE employees ADD COLUMN canteen_allowance NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN corporate_credit_card_limit NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN travel_budget_annual NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN vacation_days_accrued NUMERIC(5, 1);
ALTER TABLE employees ADD COLUMN sick_leave_days_accrued NUMERIC(5, 1);
ALTER TABLE employees ADD COLUMN parental_leave_taken_days INTEGER;
ALTER TABLE employees ADD COLUMN sabbatical_eligibility_date DATE;
ALTER TABLE employees ADD COLUMN employee_handbook_signed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN ethics_policy_signed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN non_disclosure_signed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN conflict_of_interest_signed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN data_privacy_agreement_signed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN intellectual_property_agreement_signed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN background_check_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN background_check_date DATE;
ALTER TABLE employees ADD COLUMN drug_test_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN drug_test_date DATE;
ALTER TABLE employees ADD COLUMN i9_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN w4_form_on_file BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN direct_deposit_authorized BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN exit_interview_conducted BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN offboarding_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN termination_reason VARCHAR(200);
ALTER TABLE employees ADD COLUMN rehire_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN last_updated_by VARCHAR(50) DEFAULT 'system'