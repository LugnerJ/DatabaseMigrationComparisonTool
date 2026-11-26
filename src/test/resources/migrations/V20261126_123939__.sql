DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS client_contacts;
DROP TABLE IF EXISTS company_projects;
DROP TABLE IF EXISTS billing_cycles;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS dev_lead;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary_level INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE company_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_rank INTEGER,
    description TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES company_projects(project_id),
    assigned_date DATE,
    role_title VARCHAR(100),
    allocation_percentage NUMERIC(5, 2)
);

CREATE TABLE employee_performance (
    review_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    reviewer_name VARCHAR(255),
    comments TEXT
);

CREATE TABLE billing_cycles (
    cycle_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES company_projects(project_id),
    billing_date DATE,
    amount_due NUMERIC(15, 2),
    is_paid BOOLEAN DEFAULT FALSE
);

CREATE TABLE client_contacts (
    contact_id SERIAL PRIMARY KEY,
    client_name VARCHAR(255),
    contact_email VARCHAR(255),
    phone_number VARCHAR(50),
    preferred_language VARCHAR(50)
);

CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO hr_manager;
GRANT SELECT ON company_projects TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO dev_lead;
GRANT SELECT ON employees TO dev_lead;
GRANT SELECT, INSERT ON company_projects TO dev_lead;
GRANT SELECT ON billing_cycles TO dev_lead;

INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Marketing', 'Building C', 250000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Operations', 'Building A', 300000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Legal', 'Building B', 200000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary_level) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 5);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary_level) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2019-03-22', 2, 4);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary_level) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', '2021-05-10', 1, 6);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary_level) VALUES ('Bob', 'White', 'bob.white@corp.com', '2018-11-05', 3, 3);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary_level) VALUES ('Charlie', 'Davis', 'charlie.davis@corp.com', '2022-02-28', 4, 2);

INSERT INTO company_projects (project_name, start_date, end_date, priority_rank, description) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'Move infrastructure to AWS');
INSERT INTO company_projects (project_name, start_date, end_date, priority_rank, description) VALUES ('Data Warehouse', '2023-06-01', '2024-06-01', 2, 'Build centralized data store');
INSERT INTO company_projects (project_name, start_date, end_date, priority_rank, description) VALUES ('New Website', '2023-03-01', '2023-09-01', 3, 'Redesign corporate portal');

INSERT INTO project_assignments (emp_id, project_id, assigned_date, role_title, allocation_percentage) VALUES (1, 1, '2023-01-05', 'Lead Engineer', 100.00);
INSERT INTO project_assignments (emp_id, project_id, assigned_date, role_title, allocation_percentage) VALUES (3, 1, '2023-01-05', 'Backend Developer', 80.00);
INSERT INTO project_assignments (emp_id, project_id, assigned_date, role_title, allocation_percentage) VALUES (5, 2, '2023-06-15', 'Analyst', 50.00);

INSERT INTO employee_performance (emp_id, review_date, rating, reviewer_name, comments) VALUES (1, '2023-12-01', 5, 'Manager A', 'Excellent performance');
INSERT INTO employee_performance (emp_id, review_date, rating, reviewer_name, comments) VALUES (2, '2023-12-01', 4, 'Manager B', 'Good contribution');
INSERT INTO employee_performance (emp_id, review_date, rating, reviewer_name, comments) VALUES (3, '2023-12-01', 5, 'Manager A', 'Great work on cloud migration');

INSERT INTO billing_cycles (project_id, billing_date, amount_due, is_paid) VALUES (1, '2023-02-01', 5000.00, TRUE);
INSERT INTO billing_cycles (project_id, billing_date, amount_due, is_paid) VALUES (2, '2023-07-01', 7500.00, FALSE);
INSERT INTO billing_cycles (project_id, billing_date, amount_due, is_paid) VALUES (3, '2023-04-01', 2000.00, TRUE);

INSERT INTO client_contacts (client_name, contact_email, phone_number, preferred_language) VALUES ('Tech Corp', 'contact@techcorp.com', '555-0101', 'English');
INSERT INTO client_contacts (client_name, contact_email, phone_number, preferred_language) VALUES ('Data Solutions', 'info@datasol.com', '555-0202', 'French');
INSERT INTO client_contacts (client_name, contact_email, phone_number, preferred_language) VALUES ('Global Marketing', 'hello@globalmark.com', '555-0303', 'Spanish');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN residential_address TEXT;
ALTER TABLE employees ADD COLUMN status_code INTEGER;
ALTER TABLE employees ADD COLUMN exit_interview_notes TEXT;
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN travel_availability BOOLEAN;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN educational_background TEXT;
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE employees ADD COLUMN account_locked BOOLEAN;
ALTER TABLE employees ADD COLUMN password_reset_required BOOLEAN;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(1024);
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN jira_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN mentor_id INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN retirement_plan_enrollment BOOLEAN;
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN gender VARCHAR(50);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE employees ADD COLUMN office_seat_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN access_key_card_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN hardware_laptop_serial VARCHAR(100);
ALTER TABLE employees ADD COLUMN hardware_monitor_serial VARCHAR(100);
ALTER TABLE employees ADD COLUMN hardware_phone_serial VARCHAR(100);
ALTER TABLE employees ADD COLUMN software_license_key TEXT;
ALTER TABLE employees ADD COLUMN ip_whitelist_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN data_access_role VARCHAR(100);
ALTER TABLE employees ADD COLUMN audit_log_active BOOLEAN;
ALTER TABLE employees ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN preferred_office_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_vpn_required BOOLEAN;
ALTER TABLE employees ADD COLUMN company_car_issued BOOLEAN;
ALTER TABLE employees ADD COLUMN company_credit_card_issued BOOLEAN;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN notice_period_days INTEGER;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN contract_end_date DATE;
ALTER TABLE employees ADD COLUMN background_check_status VARCHAR(100);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(100);
ALTER TABLE employees ADD COLUMN work_permit_expiry DATE;
ALTER TABLE employees ADD COLUMN disciplinary_record_count INTEGER;
ALTER TABLE employees ADD COLUMN training_completion_score NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN total_bonus_amount NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN stock_options_granted INTEGER;
ALTER TABLE employees ADD COLUMN current_project_count INTEGER;
ALTER TABLE employees ADD COLUMN team_lead_id INTEGER;
ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN company_vehicle_plate VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_key_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN has_security_token BOOLEAN;
ALTER TABLE employees ADD COLUMN last_training_date DATE;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN performance_improvement_plan BOOLEAN;
ALTER TABLE employees ADD COLUMN sabbatical_balance_days INTEGER;
ALTER TABLE employees ADD COLUMN sick_leave_balance_days INTEGER;
ALTER TABLE employees ADD COLUMN vacation_balance_days INTEGER;
ALTER TABLE employees ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN currency_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN business_unit_id INTEGER;
ALTER TABLE employees ADD COLUMN region_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(100);
ALTER TABLE employees ADD COLUMN locale VARCHAR(20);
ALTER TABLE employees ADD COLUMN notification_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN theme_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN data_export_permitted BOOLEAN;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN secondary_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN fax_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN zoom_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_profile_url TEXT;
ALTER TABLE employees ADD COLUMN portfolio_url TEXT;
ALTER TABLE employees ADD COLUMN references_checked BOOLEAN;
ALTER TABLE employees ADD COLUMN recruiter_id INTEGER;
ALTER TABLE employees ADD COLUMN lead_source VARCHAR(100);
ALTER TABLE employees ADD COLUMN exit_reason VARCHAR(255);
ALTER TABLE employees ADD COLUMN rehire_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN archived_status BOOLEAN;
ALTER TABLE employees ADD COLUMN archive_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_modified_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN created_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN created_date TIMESTAMP;