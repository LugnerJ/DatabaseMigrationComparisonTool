DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_locations;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS analyst_user;
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE company_locations (
    location_id INTEGER PRIMARY KEY,
    street_address TEXT NOT NULL,
    city_name TEXT NOT NULL,
    state_code CHAR(2) NOT NULL,
    postal_code INTEGER NOT NULL,
    country_region TEXT DEFAULT 'USA',
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name TEXT NOT NULL,
    location_id INTEGER REFERENCES company_locations(location_id),
    manager_id INTEGER,
    budget_limit NUMERIC(15, 2),
    dept_code VARCHAR(10) UNIQUE
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email_address TEXT UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary_amount NUMERIC(12, 2),
    job_title TEXT,
    is_contractor BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_metadata (
    project_id INTEGER PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    assigned_dept_id INTEGER REFERENCES departments(dept_id)
);
CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status_flag VARCHAR(20)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES project_metadata(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned TEXT,
    allocation_percentage INTEGER,
    start_date DATE
);
GRANT SELECT, INSERT, UPDATE ON company_locations TO dev_user;
GRANT SELECT, INSERT, UPDATE ON departments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_metadata TO dev_user;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO dev_user;
GRANT SELECT ON company_locations TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON project_metadata TO analyst_user;
GRANT SELECT ON employee_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO company_locations (location_id, street_address, city_name, state_code, postal_code) VALUES (1, '100 Main St', 'New York', 'NY', 10001);
INSERT INTO company_locations (location_id, street_address, city_name, state_code, postal_code) VALUES (2, '200 Oak Ave', 'Chicago', 'IL', 60601);
INSERT INTO company_locations (location_id, street_address, city_name, state_code, postal_code) VALUES (3, '300 Pine Dr', 'Austin', 'TX', 73301);
INSERT INTO company_locations (location_id, street_address, city_name, state_code, postal_code) VALUES (4, '400 Elm St', 'Seattle', 'WA', 98101);
INSERT INTO company_locations (location_id, street_address, city_name, state_code, postal_code) VALUES (5, '500 Birch Rd', 'Denver', 'CO', 80201);
INSERT INTO departments (dept_id, dept_name, location_id, budget_limit, dept_code) VALUES (10, 'Engineering', 1, 500000.00, 'ENG');
INSERT INTO departments (dept_id, dept_name, location_id, budget_limit, dept_code) VALUES (20, 'Sales', 2, 300000.00, 'SLS');
INSERT INTO departments (dept_id, dept_name, location_id, budget_limit, dept_code) VALUES (30, 'Marketing', 3, 200000.00, 'MKT');
INSERT INTO employees (emp_id, first_name, last_name, email_address, dept_id, salary_amount) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 10, 95000.00);
INSERT INTO employees (emp_id, first_name, last_name, email_address, dept_id, salary_amount) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 10, 85000.00);
INSERT INTO employees (emp_id, first_name, last_name, email_address, dept_id, salary_amount) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 20, 75000.00);
INSERT INTO employees (emp_id, first_name, last_name, email_address, dept_id, salary_amount) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 30, 80000.00);
INSERT INTO employees (emp_id, first_name, last_name, email_address, dept_id, salary_amount) VALUES (105, 'Evan', 'Wright', 'evan@company.com', 20, 70000.00);
INSERT INTO project_metadata (project_id, project_name, start_date, end_date, priority_level, assigned_dept_id) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 10);
INSERT INTO project_metadata (project_id, project_name, start_date, end_date, priority_level, assigned_dept_id) VALUES (2, 'CRM Upgrade', '2023-06-01', '2023-11-30', 2, 20);
INSERT INTO project_metadata (project_id, project_name, start_date, end_date, priority_level, assigned_dept_id) VALUES (3, 'Brand Revamp', '2023-09-01', '2024-03-31', 3, 30);
INSERT INTO employee_tasks (task_id, emp_id, task_description, estimated_hours, actual_hours, status_flag) VALUES (1, 101, 'Architecture Design', 100, 90, 'COMPLETED');
INSERT INTO employee_tasks (task_id, emp_id, task_description, estimated_hours, actual_hours, status_flag) VALUES (2, 102, 'Database Setup', 80, 85, 'COMPLETED');
INSERT INTO employee_tasks (task_id, emp_id, task_description, estimated_hours, actual_hours, status_flag) VALUES (3, 103, 'Lead Generation', 120, 110, 'IN_PROGRESS');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned, allocation_percentage, start_date) VALUES (1, 1, 101, 'Lead Architect', 50, '2023-01-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned, allocation_percentage, start_date) VALUES (2, 1, 102, 'DBA', 50, '2023-01-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned, allocation_percentage, start_date) VALUES (3, 2, 103, 'Sales Lead', 100, '2023-06-01');
ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(15);
ALTER TABLE project_metadata ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE project_metadata ADD COLUMN project_status TEXT;
ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members RENAME COLUMN emp_id TO id;
ALTER TABLE staff_members RENAME COLUMN first_name TO given_name;
ALTER TABLE staff_members RENAME COLUMN last_name TO family_name;
ALTER TABLE staff_members RENAME COLUMN email_address TO email;
ALTER TABLE staff_members RENAME COLUMN salary_amount TO base_salary;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE company_locations ADD COLUMN timezone TEXT DEFAULT 'UTC';
ALTER TABLE company_locations ADD COLUMN office_square_footage INTEGER;
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(5);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE staff_members ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE staff_members ADD COLUMN emergency_contact_phone VARCHAR(15);
ALTER TABLE staff_members ADD COLUMN secondary_email TEXT;
ALTER TABLE staff_members ADD COLUMN preferred_language VARCHAR(20) DEFAULT 'English';
ALTER TABLE staff_members ADD COLUMN passport_number TEXT;
ALTER TABLE staff_members ADD COLUMN nationality TEXT;
ALTER TABLE staff_members ADD COLUMN home_country TEXT;
ALTER TABLE staff_members ADD COLUMN date_of_birth DATE;
ALTER TABLE staff_members ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE staff_members ADD COLUMN health_insurance_id VARCHAR(20);
ALTER TABLE staff_members ADD COLUMN retirement_plan_status TEXT;
ALTER TABLE staff_members ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE staff_members ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE staff_members ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE staff_members ADD COLUMN last_review_date DATE;
ALTER TABLE staff_members ADD COLUMN next_review_date DATE;
ALTER TABLE staff_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE staff_members ADD COLUMN career_path_notes TEXT;
ALTER TABLE staff_members ADD COLUMN desk_location_id INTEGER;
ALTER TABLE staff_members ADD COLUMN badge_access_id INTEGER;
ALTER TABLE staff_members ADD COLUMN access_card_serial VARCHAR(30);
ALTER TABLE staff_members ADD COLUMN company_car_id VARCHAR(20);
ALTER TABLE staff_members ADD COLUMN work_from_home_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE staff_members ADD COLUMN daily_lunch_allowance NUMERIC(5, 2);
ALTER TABLE staff_members ADD COLUMN training_budget_allocated NUMERIC(8, 2);
ALTER TABLE staff_members ADD COLUMN travel_authorization_limit NUMERIC(10, 2);
ALTER TABLE staff_members ADD COLUMN bonus_tier VARCHAR(10);
ALTER TABLE staff_members ADD COLUMN profit_sharing_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE staff_members ADD COLUMN stock_options_granted INTEGER;
ALTER TABLE staff_members ADD COLUMN vest_date DATE;
ALTER TABLE staff_members ADD COLUMN equity_percentage NUMERIC(5, 4);
ALTER TABLE staff_members ADD COLUMN office_region_id INTEGER;
ALTER TABLE staff_members ADD COLUMN tax_residency_status TEXT;
ALTER TABLE staff_members ADD COLUMN withholding_status TEXT;
ALTER TABLE staff_members ADD COLUMN bank_account_iban VARCHAR(34);
ALTER TABLE staff_members ADD COLUMN bank_routing_number VARCHAR(15);
ALTER TABLE staff_members ADD COLUMN primary_banking_provider TEXT;
ALTER TABLE staff_members ADD COLUMN payroll_cycle_frequency VARCHAR(20);
ALTER TABLE staff_members ADD COLUMN remote_hardware_allowance NUMERIC(8, 2);
ALTER TABLE staff_members ADD COLUMN office_equipment_allowance NUMERIC(8, 2);
ALTER TABLE staff_members ADD COLUMN wellness_program_enrollment BOOLEAN DEFAULT FALSE;
ALTER TABLE staff_members ADD COLUMN gym_membership_subsidized BOOLEAN DEFAULT FALSE;
ALTER TABLE staff_members ADD COLUMN fitness_tracker_provided BOOLEAN DEFAULT FALSE;
ALTER TABLE staff_members ADD COLUMN company_laptop_serial VARCHAR(50);
ALTER TABLE staff_members ADD COLUMN mobile_device_id VARCHAR(50);
ALTER TABLE staff_members ADD COLUMN software_license_tier VARCHAR(20);
ALTER TABLE staff_members ADD COLUMN cloud_access_level VARCHAR(20);
ALTER TABLE staff_members ADD COLUMN network_permissions_set BOOLEAN DEFAULT TRUE;
ALTER TABLE staff_members ADD COLUMN data_privacy_training_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE staff_members ADD COLUMN security_awareness_score INTEGER;
ALTER TABLE staff_members ADD COLUMN ethical_conduct_agreement_signed BOOLEAN DEFAULT FALSE;
ALTER TABLE staff_members ADD COLUMN disclosure_agreement_signed BOOLEAN DEFAULT FALSE;
ALTER TABLE staff_members ADD COLUMN ip_assignment_signed BOOLEAN DEFAULT FALSE;
ALTER TABLE staff_members ADD COLUMN conflicts_of_interest_disclosure TEXT;
ALTER TABLE staff_members ADD COLUMN remote_office_location_id INTEGER;
ALTER TABLE staff_members ADD COLUMN emergency_evacuation_floor INTEGER;
ALTER TABLE staff_members ADD COLUMN designated_assembly_point TEXT;
ALTER TABLE staff_members ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE staff_members ADD COLUMN commuter_benefit_amount NUMERIC(6, 2);
ALTER TABLE staff_members ADD COLUMN bike_storage_access_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE staff_members ADD COLUMN electric_vehicle_charging_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE staff_members ADD COLUMN cafeteria_meal_plan_tier VARCHAR(10);
ALTER TABLE staff_members ADD COLUMN coffee_preference VARCHAR(20);
ALTER TABLE staff_members ADD COLUMN allergies_disclosed TEXT;
ALTER TABLE staff_members ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE staff_members ADD COLUMN uniform_size VARCHAR(5);
ALTER TABLE staff_members ADD COLUMN preferred_pronouns VARCHAR(10);
ALTER TABLE staff_members ADD COLUMN emergency_notify_list_text TEXT;
ALTER TABLE staff_members ADD COLUMN anniversary_gift_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE staff_members ADD COLUMN birthday_celebrated_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE staff_members ADD COLUMN recognition_badge_count INTEGER;
ALTER TABLE staff_members ADD COLUMN mentor_assigned_id INTEGER;
ALTER TABLE staff_members ADD COLUMN protege_assigned_id INTEGER;
ALTER TABLE staff_members ADD COLUMN talent_pool_categorization VARCHAR(50);
ALTER TABLE staff_members ADD COLUMN exit_interview_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE staff_members ADD COLUMN severance_package_details TEXT;
ALTER TABLE staff_members ADD COLUMN cobra_enrollment_date DATE;
ALTER TABLE staff_members ADD COLUMN termination_reason_code VARCHAR(10);
ALTER TABLE staff_members ADD COLUMN rehire_eligibility_status BOOLEAN DEFAULT TRUE;
ALTER TABLE staff_members ADD COLUMN final_compensation_amount NUMERIC(12, 2);
ALTER TABLE staff_members ADD COLUMN equipment_returned_status BOOLEAN DEFAULT FALSE;
ALTER TABLE staff_members ADD COLUMN badge_deactivated_status BOOLEAN DEFAULT FALSE;
ALTER TABLE staff_members ADD COLUMN final_paycheck_issued_date DATE;
ALTER TABLE staff_members ADD COLUMN offboarding_complete_date DATE;
ALTER TABLE staff_members ADD COLUMN archival_status BOOLEAN DEFAULT FALSE;
ALTER TABLE staff_members ADD COLUMN record_retention_period_years INTEGER;
ALTER TABLE staff_members ADD COLUMN legal_hold_active BOOLEAN DEFAULT FALSE;
ALTER TABLE staff_members ADD COLUMN data_deletion_date DATE;
ALTER TABLE staff_members ADD COLUMN anonymized_status BOOLEAN DEFAULT FALSE;
ALTER TABLE staff_members ADD COLUMN deletion_confirmed_by TEXT;
ALTER TABLE staff_members ADD COLUMN comment_audit_trail TEXT;
ALTER TABLE staff_members ADD COLUMN verification_hash_key TEXT;
ALTER TABLE staff_members ADD COLUMN access_token_id VARCHAR(64);
ALTER TABLE staff_members ADD COLUMN login_attempts_count INTEGER DEFAULT 0;
ALTER TABLE staff_members ADD COLUMN lock_status BOOLEAN DEFAULT FALSE;
ALTER TABLE staff_members ADD COLUMN last_login_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE staff_members ADD COLUMN password_reset_required BOOLEAN DEFAULT TRUE;
ALTER TABLE staff_members ADD COLUMN mfa_enabled_status BOOLEAN DEFAULT FALSE;
ALTER TABLE staff_members ADD COLUMN recovery_email_address TEXT;
ALTER TABLE staff_members ADD COLUMN bio_data_collected BOOLEAN DEFAULT FALSE;
ALTER TABLE staff_members ADD COLUMN last_training_date DATE;
ALTER TABLE staff_members ADD COLUMN next_certification_due_date DATE