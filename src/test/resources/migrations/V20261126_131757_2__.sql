DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_metadata;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS report_user;

CREATE TABLE company_metadata (
    id SERIAL PRIMARY KEY,
    company_name TEXT NOT NULL,
    founded_year INTEGER,
    tax_identifier TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    registration_date DATE DEFAULT CURRENT_DATE,
    description TEXT,
    region TEXT,
    currency_code TEXT,
    internal_code VARCHAR(20)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL,
    office_location TEXT,
    budget NUMERIC(15, 2),
    head_of_dept TEXT,
    contact_email TEXT,
    floor_number INTEGER,
    has_remote_policy BOOLEAN,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    full_name TEXT NOT NULL,
    email TEXT UNIQUE,
    hire_date DATE,
    salary INTEGER,
    is_manager BOOLEAN,
    department_id INTEGER REFERENCES departments(dept_id),
    job_title TEXT,
    performance_rating INTEGER,
    last_login TIMESTAMP,
    skills TEXT[],
    contract_type TEXT
);

CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    title TEXT NOT NULL,
    priority INTEGER,
    deadline DATE,
    status TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT,
    category TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name TEXT,
    start_date DATE,
    role_in_project TEXT,
    allocation_percentage INTEGER,
    project_phase TEXT,
    is_billable BOOLEAN,
    manager_id INTEGER,
    cost_center TEXT
);

CREATE ROLE analyst_role;
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT analyst_role TO report_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;

INSERT INTO company_metadata (company_name, founded_year, tax_identifier, description) 
VALUES ('Global Tech Corp', 2010, 'TX-998877', 'Leading innovation hub');

INSERT INTO departments (dept_name, office_location, budget) 
VALUES ('Engineering', 'New York', 5000000.00), ('Marketing', 'London', 2500000.00);

INSERT INTO employees (full_name, email, job_title, department_id) 
VALUES ('John Doe', 'john@example.com', 'Developer', 1), ('Jane Smith', 'jane@example.com', 'Designer', 1);

INSERT INTO employee_tasks (emp_id, title, priority, status) 
VALUES (1, 'Develop API', 1, 'In Progress'), (2, 'Design UX', 2, 'Pending');

INSERT INTO project_assignments (emp_id, project_name, role_in_project) 
VALUES (1, 'Migration V1', 'Lead'), (2, 'Migration V1', 'Support');

ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN alternate_email TEXT;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN primary_language TEXT;
ALTER TABLE employees ADD COLUMN social_security_hash TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE employees ADD COLUMN office_desk_number TEXT;
ALTER TABLE employees ADD COLUMN access_card_id TEXT;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN uniform_size TEXT;
ALTER TABLE employees ADD COLUMN laptop_serial_number TEXT;
ALTER TABLE employees ADD COLUMN monitor_count INTEGER;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN zip_code TEXT;
ALTER TABLE employees ADD COLUMN city TEXT;
ALTER TABLE employees ADD COLUMN state TEXT;
ALTER TABLE employees ADD COLUMN country TEXT;
ALTER TABLE employees ADD COLUMN nationality TEXT;
ALTER TABLE employees ADD COLUMN marital_status TEXT;
ALTER TABLE employees ADD COLUMN number_of_dependents INTEGER;
ALTER TABLE employees ADD COLUMN passport_number TEXT;
ALTER TABLE employees ADD COLUMN visa_status TEXT;
ALTER TABLE employees ADD COLUMN certification_list TEXT[];
ALTER TABLE employees ADD COLUMN university_name TEXT;
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN gpa_score NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN favorite_color TEXT;
ALTER TABLE employees ADD COLUMN hobby TEXT;
ALTER TABLE employees ADD COLUMN current_project_count INTEGER;
ALTER TABLE employees ADD COLUMN probation_period_end DATE;
ALTER TABLE employees ADD COLUMN benefits_tier TEXT;
ALTER TABLE employees ADD COLUMN parking_spot_id TEXT;
ALTER TABLE employees ADD COLUMN cafeteria_card_number TEXT;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN pension_id TEXT;
ALTER TABLE employees ADD COLUMN stock_options_count INTEGER;
ALTER TABLE employees ADD COLUMN vesting_date DATE;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN rehire_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN total_experience_years INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer TEXT;
ALTER TABLE employees ADD COLUMN relocation_package_value NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN sign_on_bonus NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN annual_leave_days INTEGER;
ALTER TABLE employees ADD COLUMN sick_leave_days INTEGER;
ALTER TABLE employees ADD COLUMN flex_hours_policy BOOLEAN;
ALTER TABLE employees ADD COLUMN office_key_id TEXT;
ALTER TABLE employees ADD COLUMN locker_number TEXT;
ALTER TABLE employees ADD COLUMN bike_rack_location TEXT;
ALTER TABLE employees ADD COLUMN corporate_credit_card_id TEXT;
ALTER TABLE employees ADD COLUMN travel_allowance_daily NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN internal_wiki_page_link TEXT;
ALTER TABLE employees ADD COLUMN Slack_username TEXT;
ALTER TABLE employees ADD COLUMN GitHub_username TEXT;
ALTER TABLE employees ADD COLUMN Jira_username TEXT;
ALTER TABLE employees ADD COLUMN Confluence_username TEXT;
ALTER TABLE employees ADD COLUMN Zoom_id TEXT;
ALTER TABLE employees ADD COLUMN Microsoft_Teams_id TEXT;
ALTER TABLE employees ADD COLUMN Employee_ID_Card_Version TEXT;
ALTER TABLE employees ADD COLUMN Security_Training_Completed BOOLEAN;
ALTER TABLE employees ADD COLUMN compliance_agreement_signed BOOLEAN;
ALTER TABLE employees ADD COLUMN health_insurance_plan TEXT;
ALTER TABLE employees ADD COLUMN dental_insurance_plan TEXT;
ALTER TABLE employees ADD COLUMN vision_insurance_plan TEXT;
ALTER TABLE employees ADD COLUMN life_insurance_beneficiary TEXT;
ALTER TABLE employees ADD COLUMN long_term_disability_coverage BOOLEAN;
ALTER TABLE employees ADD COLUMN short_term_disability_coverage BOOLEAN;
ALTER TABLE employees ADD COLUMN retirement_fund_id TEXT;
ALTER TABLE employees ADD COLUMN direct_deposit_routing_number TEXT;
ALTER TABLE employees ADD COLUMN direct_deposit_account_number TEXT;
ALTER TABLE employees ADD COLUMN bank_name TEXT;
ALTER TABLE employees ADD COLUMN account_type TEXT;
ALTER TABLE employees ADD COLUMN tax_withholding_allowances INTEGER;
ALTER TABLE employees ADD COLUMN state_tax_exempt BOOLEAN;
ALTER TABLE employees ADD COLUMN federal_tax_exempt BOOLEAN;
ALTER TABLE employees ADD COLUMN employee_referral_bonus_paid BOOLEAN;
ALTER TABLE employees ADD COLUMN years_of_service_anniversary DATE;
ALTER TABLE employees ADD COLUMN last_performance_review_score INTEGER;
ALTER TABLE employees ADD COLUMN performance_improvement_plan BOOLEAN;
ALTER TABLE employees ADD COLUMN employee_recognition_awards TEXT;
ALTER TABLE employees ADD COLUMN disciplinary_actions_count INTEGER;
ALTER TABLE employees ADD COLUMN internal_transfer_history TEXT;
ALTER TABLE employees ADD COLUMN work_from_home_percentage INTEGER;
ALTER TABLE employees ADD COLUMN equipment_return_status BOOLEAN;
ALTER TABLE employees ADD COLUMN exit_interview_completed BOOLEAN;
ALTER TABLE employees ADD COLUMN post_employment_restriction_months INTEGER;
ALTER TABLE employees ADD COLUMN server_access_rights TEXT;
ALTER TABLE employees ADD COLUMN file_share_permissions TEXT;
ALTER TABLE employees ADD COLUMN email_alias TEXT;
ALTER TABLE employees ADD COLUMN digital_signature_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN time_zone_offset TEXT;
ALTER TABLE employees ADD COLUMN preferred_communication_channel TEXT;
ALTER TABLE employees ADD COLUMN language_proficiency_level TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_relationship TEXT;
ALTER TABLE employees ADD COLUMN bio_text TEXT;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE employees ADD COLUMN status_update_frequency TEXT;
ALTER TABLE employees ADD COLUMN mentoring_program_participation BOOLEAN;
ALTER TABLE employees ADD COLUMN community_service_hours INTEGER;
ALTER TABLE employees ADD COLUMN internal_committee_memberships TEXT;
ALTER TABLE employees ADD COLUMN project_management_methodology_preference TEXT;
ALTER TABLE employees ADD COLUMN hardware_preferences TEXT;
ALTER TABLE employees ADD COLUMN software_stack_specialization TEXT;
ALTER TABLE employees ADD COLUMN preferred_meeting_times TEXT;
ALTER TABLE employees ADD COLUMN office_noise_preference TEXT;
ALTER TABLE employees ADD COLUMN ergonomic_equipment_requested BOOLEAN;
ALTER TABLE employees ADD COLUMN accessibility_accommodations_required BOOLEAN;
ALTER TABLE employees ADD COLUMN training_budget_allocation NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN education_reimbursement_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN patent_filing_count INTEGER;
ALTER TABLE employees ADD COLUMN conference_attendance_count INTEGER;
ALTER TABLE employees ADD COLUMN whitepaper_publication_count INTEGER;
ALTER TABLE employees ADD COLUMN volunteer_role_within_company TEXT;
ALTER TABLE employees ADD COLUMN internal_mentor_id INTEGER;
ALTER TABLE employees ADD COLUMN external_mentor_id INTEGER;
ALTER TABLE employees ADD COLUMN fitness_program_participation BOOLEAN;
ALTER TABLE employees ADD COLUMN mental_health_support_opt_in BOOLEAN;
ALTER TABLE employees ADD COLUMN team_building_activity_participation_rate NUMERIC(5, 2)