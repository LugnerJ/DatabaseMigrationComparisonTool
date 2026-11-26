DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS data_entry_user;

CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    building_name VARCHAR(255) NOT NULL,
    street_address VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20),
    capacity INTEGER DEFAULT 100,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_name VARCHAR(255),
    budget NUMERIC(15, 2),
    location_id INTEGER REFERENCES office_locations(location_id),
    cost_center_code VARCHAR(20),
    internal_phone VARCHAR(20),
    email_alias VARCHAR(100),
    is_operational BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    job_title VARCHAR(100),
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    reports_to INTEGER,
    status VARCHAR(50),
    emergency_contact VARCHAR(255),
    national_id VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    budget_allocated INTEGER,
    client_name VARCHAR(255),
    project_lead_id INTEGER REFERENCES employees(employee_id),
    description TEXT,
    is_confidential BOOLEAN DEFAULT FALSE,
    project_phase VARCHAR(50)
);

CREATE TABLE work_logs (
    log_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    hours_worked NUMERIC(5, 2),
    log_date DATE,
    task_description TEXT,
    location_remote BOOLEAN DEFAULT FALSE,
    approval_status VARCHAR(20),
    submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    billing_rate NUMERIC(10, 2)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_in_project VARCHAR(100),
    assigned_date DATE,
    allocation_percentage INTEGER,
    is_primary_assignment BOOLEAN DEFAULT TRUE,
    access_level VARCHAR(20)
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE data_entry_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON office_locations TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON work_logs TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON work_logs TO data_entry_user;
GRANT SELECT, INSERT ON project_assignments TO data_entry_user;
GRANT SELECT ON projects TO data_entry_user;
GRANT SELECT ON employees TO data_entry_user;

INSERT INTO office_locations (location_id, building_name, street_address, city, country) VALUES (1, 'Main Tower', '123 Tech Way', 'San Francisco', 'USA');
INSERT INTO departments (department_id, dept_name, budget, location_id) VALUES (10, 'Engineering', 5000000.00, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id) VALUES (100, 'John', 'Doe', 'john.doe@example.com', '2020-01-01', 10);
INSERT INTO projects (project_id, project_name, project_lead_id) VALUES (1, 'Cloud Migration', 100);
INSERT INTO work_logs (log_id, employee_id, project_id, hours_worked, log_date) VALUES (1000, 100, 1, 8.5, '2023-10-01');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_in_project) VALUES (500, 100, 1, 'Lead Developer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN current_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN education_degree VARCHAR(255);
ALTER TABLE employees ADD COLUMN license_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN entry_score INTEGER;
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(100);
ALTER TABLE employees ADD COLUMN travel_willingness BOOLEAN;
ALTER TABLE employees ADD COLUMN mobility_assistance BOOLEAN;
ALTER TABLE employees ADD COLUMN parking_spot_id INTEGER;
ALTER TABLE employees ADD COLUMN locker_number INTEGER;
ALTER TABLE employees ADD COLUMN keycard_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN pension_plan_id INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN fitness_allowance_enrolled BOOLEAN;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_work_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_desk_number INTEGER;
ALTER TABLE employees ADD COLUMN printer_access_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN laptop_asset_tag VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN skype_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN jira_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN confluence_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN tfs_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating_last_year INTEGER;
ALTER TABLE employees ADD COLUMN mentorship_count INTEGER;
ALTER TABLE employees ADD COLUMN volunteering_hours INTEGER;
ALTER TABLE employees ADD COLUMN community_group_membership VARCHAR(255);
ALTER TABLE employees ADD COLUMN primary_skillset VARCHAR(255);
ALTER TABLE employees ADD COLUMN secondary_skillset VARCHAR(255);
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN awards_received TEXT;
ALTER TABLE employees ADD COLUMN publications TEXT;
ALTER TABLE employees ADD COLUMN patent_count INTEGER;
ALTER TABLE employees ADD COLUMN clearance_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_zone VARCHAR(10);
ALTER TABLE employees ADD COLUMN workstation_monitor_count INTEGER;
ALTER TABLE employees ADD COLUMN preferred_keyboard_layout VARCHAR(50);
ALTER TABLE employees ADD COLUMN accessibility_needs TEXT;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN retention_bonus_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN equity_vesting_date DATE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN exit_interview_notes TEXT;
ALTER TABLE employees ADD COLUMN rehire_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN external_contractor_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN billing_department_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN project_billing_percentage INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance_expiry DATE;
ALTER TABLE employees ADD COLUMN badge_access_history_retention_days INTEGER;
ALTER TABLE employees ADD COLUMN remote_access_vpn_required BOOLEAN;
ALTER TABLE employees ADD COLUMN home_office_allowance_claimed BOOLEAN;
ALTER TABLE employees ADD COLUMN ergonomic_equipment_approved BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_vacation_period VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_evacuation_floor_number INTEGER;
ALTER TABLE employees ADD COLUMN assigned_parking_gate_id VARCHAR(10);
ALTER TABLE employees ADD COLUMN cafeteria_subscription_active BOOLEAN;
ALTER TABLE employees ADD COLUMN corporate_card_holder BOOLEAN;
ALTER TABLE employees ADD COLUMN travel_agency_profile_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_expiry_date DATE;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employees ADD COLUMN residency_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN number_of_dependents INTEGER;
ALTER TABLE employees ADD COLUMN referral_source VARCHAR(100);
ALTER TABLE employees ADD COLUMN signing_bonus_amount INTEGER;
ALTER TABLE employees ADD COLUMN relocation_package_included BOOLEAN;
ALTER TABLE employees ADD COLUMN immigration_lawyer_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN notice_period_days INTEGER;
ALTER TABLE employees ADD COLUMN resignation_notice_date DATE;
ALTER TABLE employees ADD COLUMN garden_leave_status BOOLEAN;
ALTER TABLE employees ADD COLUMN handover_doc_link VARCHAR(255);
ALTER TABLE employees ADD COLUMN company_car_provided BOOLEAN;
ALTER TABLE employees ADD COLUMN fuel_card_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN fleet_management_notes TEXT;
ALTER TABLE employees ADD COLUMN telematics_tracking_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN last_fleet_check_date DATE;
ALTER TABLE employees ADD COLUMN driver_license_expiry DATE;
ALTER TABLE employees ADD COLUMN mileage_threshold_km INTEGER;
ALTER TABLE employees ADD COLUMN vehicle_make_model VARCHAR(255);
ALTER TABLE employees ADD COLUMN insurance_provider_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN insurance_policy_number VARCHAR(255)