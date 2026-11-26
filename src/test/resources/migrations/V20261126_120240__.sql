DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS report_generator;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location_code TEXT,
    head_of_department_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(50)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    job_title TEXT,
    manager_id INTEGER,
    skills TEXT[],
    contact_number TEXT
);

CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewer_id INTEGER REFERENCES employees(employee_id),
    bonus_amount NUMERIC(12, 2),
    objective_alignment_score INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name TEXT,
    start_date DATE,
    end_date DATE,
    allocation_percentage INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    project_phase TEXT
);

CREATE USER report_generator WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO report_generator;
GRANT SELECT ON employees TO report_generator;
GRANT SELECT ON employee_performance TO report_generator;
GRANT SELECT ON project_assignments TO report_generator;

GRANT SELECT, INSERT, UPDATE ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;

INSERT INTO departments (department_id, department_name, budget, location_code, internal_code) 
VALUES (1, 'Engineering', 5000000.00, 'NYC-01', 'ENG_001');
INSERT INTO departments (department_id, department_name, budget, location_code, internal_code) 
VALUES (2, 'Human Resources', 1200000.00, 'SFO-02', 'HR_002');
INSERT INTO departments (department_id, department_name, budget, location_code, internal_code) 
VALUES (3, 'Marketing', 2500000.00, 'LON-03', 'MKT_003');

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, job_title) 
VALUES (101, 'Alice', 'Smith', 'alice.smith@corp.com', 1, 120000, 'Lead Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, job_title) 
VALUES (102, 'Bob', 'Jones', 'bob.jones@corp.com', 1, 95000, 'Software Developer');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, job_title) 
VALUES (103, 'Charlie', 'Brown', 'charlie.brown@corp.com', 2, 85000, 'HR Specialist');

INSERT INTO employee_performance (employee_id, review_date, rating, comments, reviewer_id, bonus_amount)
VALUES (102, '2023-12-01', 5, 'Excellent performance on project X', 101, 5000.00);

INSERT INTO project_assignments (employee_id, project_name, start_date, allocation_percentage, project_phase)
VALUES (101, 'Cloud Migration', '2024-01-01', 100, 'Planning');
INSERT INTO project_assignments (employee_id, project_name, start_date, allocation_percentage, project_phase)
VALUES (102, 'Cloud Migration', '2024-01-01', 50, 'Development');

ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN preferred_name TEXT;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE employees ADD COLUMN office_desk_id TEXT;
ALTER TABLE employees ADD COLUMN last_login_timestamp TIMESTAMP;
ALTER TABLE employees ADD COLUMN current_project_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN work_email TEXT;
ALTER TABLE employees ADD COLUMN badge_number TEXT;
ALTER TABLE employees ADD COLUMN nationality TEXT;
ALTER TABLE employees ADD COLUMN gender TEXT;
ALTER TABLE employees ADD COLUMN marital_status TEXT;
ALTER TABLE employees ADD COLUMN highest_degree_attained TEXT;
ALTER TABLE employees ADD COLUMN certification_list TEXT[];
ALTER TABLE employees ADD COLUMN vehicle_plate_number TEXT;
ALTER TABLE employees ADD COLUMN corporate_credit_card_limit NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN secondary_department_id INTEGER;
ALTER TABLE employees ADD COLUMN manager_approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN vacation_days_accrued NUMERIC(5,1);
ALTER TABLE employees ADD COLUMN sick_leave_days_used INTEGER;
ALTER TABLE employees ADD COLUMN performance_review_frequency_months INTEGER DEFAULT 12;
ALTER TABLE employees ADD COLUMN ip_address_restrictions TEXT[];
ALTER TABLE employees ADD COLUMN internal_messenger_id TEXT;
ALTER TABLE employees ADD COLUMN parking_spot_id TEXT;
ALTER TABLE employees ADD COLUMN training_budget_limit NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN union_membership_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_programming_language TEXT;
ALTER TABLE employees ADD COLUMN office_location_preference TEXT;
ALTER TABLE employees ADD COLUMN remote_connection_type TEXT;
ALTER TABLE employees ADD COLUMN hardware_assignment_id TEXT;
ALTER TABLE employees ADD COLUMN software_license_keys TEXT[];
ALTER TABLE employees ADD COLUMN building_access_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN last_training_date DATE;
ALTER TABLE employees ADD COLUMN mentor_employee_id INTEGER;
ALTER TABLE employees ADD COLUMN career_path_tier INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN direct_report_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN assigned_parking_garage TEXT;
ALTER TABLE employees ADD COLUMN pantry_access_code TEXT;
ALTER TABLE employees ADD COLUMN wellness_program_enrolled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN gym_membership_id TEXT;
ALTER TABLE employees ADD COLUMN company_car_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN stock_option_grant_id TEXT;
ALTER TABLE employees ADD COLUMN vesting_start_date DATE;
ALTER TABLE employees ADD COLUMN tax_residency_country TEXT;
ALTER TABLE employees ADD COLUMN local_tax_id TEXT;
ALTER TABLE employees ADD COLUMN pension_plan_id TEXT;
ALTER TABLE employees ADD COLUMN life_insurance_beneficiary TEXT;
ALTER TABLE employees ADD COLUMN has_disability_accommodations BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN required_security_training_done BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN password_reset_required BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN mfa_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN access_logs_path TEXT;
ALTER TABLE employees ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN audit_score INTEGER DEFAULT 100;
ALTER TABLE employees ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN legal_status_code TEXT;
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE employees ADD COLUMN passport_number_hash TEXT;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN vaccination_status TEXT;
ALTER TABLE employees ADD COLUMN uniform_size TEXT;
ALTER TABLE employees ADD COLUMN signature_image_path TEXT;
ALTER TABLE employees ADD COLUMN public_key_ssh TEXT;
ALTER TABLE employees ADD COLUMN employee_handbook_signed BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN non_compete_signed BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN code_of_conduct_signed BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN data_privacy_agreement_signed BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN ip_assignment_signed BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN ethics_training_completed BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN last_background_check_date DATE;
ALTER TABLE employees ADD COLUMN background_check_status TEXT;
ALTER TABLE employees ADD COLUMN risk_level_rating INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN internal_audit_reference TEXT;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE employees ADD COLUMN slack_username TEXT;
ALTER TABLE employees ADD COLUMN github_username TEXT;
ALTER TABLE employees ADD COLUMN jira_username TEXT;
ALTER TABLE employees ADD COLUMN confluence_username TEXT;
ALTER TABLE employees ADD COLUMN zoom_account_type TEXT;
ALTER TABLE employees ADD COLUMN storage_quota_gb INTEGER DEFAULT 100;
ALTER TABLE employees ADD COLUMN email_forwarding_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN email_alias_list TEXT[];
ALTER TABLE employees ADD COLUMN mobile_device_managed BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN primary_project_id INTEGER;
ALTER TABLE employees ADD COLUMN secondary_project_id INTEGER;
ALTER TABLE employees ADD COLUMN tertiary_project_id INTEGER;
ALTER TABLE employees ADD COLUMN hourly_rate_if_contractor NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN billing_department_id INTEGER;
ALTER TABLE employees ADD COLUMN payroll_cycle_code TEXT;
ALTER TABLE employees ADD COLUMN is_exempt_from_overtime BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN target_bonus_percentage INTEGER DEFAULT 10;
ALTER TABLE employees ADD COLUMN actual_bonus_percentage INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN quarterly_evaluation_due_date DATE;
ALTER TABLE employees ADD COLUMN annual_evaluation_due_date DATE;
ALTER TABLE employees ADD COLUMN promotion_readiness_score INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN mentor_approval_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN training_courses_ids INTEGER[];
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN previous_title_held TEXT;
ALTER TABLE employees ADD COLUMN total_service_years INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN is_terminated BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN exit_interview_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN offboarding_completed_date DATE;
ALTER TABLE employees ADD COLUMN offboarding_notes TEXT;
ALTER TABLE employees ADD COLUMN assets_returned_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN severance_package_amount NUMERIC(12,2);
ALTER TABLE employees ADD COLUMN unemployment_insurance_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN final_paycheck_date DATE;
ALTER TABLE employees ADD COLUMN archived_file_path TEXT;
ALTER TABLE employees ADD COLUMN retention_policy_expiry_date DATE;
ALTER TABLE employees ADD COLUMN deleted_by_user_id INTEGER;
ALTER TABLE employees ADD COLUMN deletion_timestamp TIMESTAMP;