DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS salary_history;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS report_viewer;
CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    street_address VARCHAR(255),
    city VARCHAR(100),
    state_province VARCHAR(100),
    postal_code VARCHAR(20),
    country_name VARCHAR(100),
    building_capacity INTEGER,
    wifi_ssid VARCHAR(100),
    last_inspection_date DATE,
    fire_safety_rating INTEGER
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100),
    manager_id INTEGER,
    location_id INTEGER,
    budget_allocation NUMERIC(15, 2),
    is_active BOOLEAN,
    created_at TIMESTAMP,
    dept_email VARCHAR(255),
    fax_number VARCHAR(50),
    office_floor INTEGER
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(150),
    hire_date DATE,
    job_title VARCHAR(100),
    salary_level INTEGER,
    manager_emp_id INTEGER,
    dept_id INTEGER,
    is_remote BOOLEAN,
    contract_type VARCHAR(50),
    emergency_contact VARCHAR(150),
    ssn_last_four VARCHAR(4),
    date_of_birth DATE,
    vacation_days_remaining INTEGER
);
CREATE TABLE salary_history (
    history_id INTEGER PRIMARY KEY,
    emp_id INTEGER,
    change_date DATE,
    old_amount NUMERIC(15, 2),
    new_amount NUMERIC(15, 2),
    change_reason VARCHAR(255),
    approved_by VARCHAR(100),
    adjustment_type VARCHAR(50),
    is_provisional BOOLEAN,
    audit_code VARCHAR(50)
);
CREATE TABLE employee_performance (
    performance_id INTEGER PRIMARY KEY,
    emp_id INTEGER,
    review_date DATE,
    score_numerical INTEGER,
    reviewer_comments TEXT,
    goal_met_percentage NUMERIC(5, 2),
    bonus_eligible BOOLEAN,
    peer_review_avg NUMERIC(3, 2),
    training_hours_completed INTEGER,
    improvement_plan_active BOOLEAN
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER,
    project_code VARCHAR(50),
    start_date DATE,
    end_date DATE,
    role_description VARCHAR(255),
    billable_hours_monthly INTEGER,
    project_status VARCHAR(50),
    is_lead BOOLEAN,
    security_clearance_level INTEGER
);
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO hr_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
INSERT INTO office_locations VALUES (1, '123 Main St', 'New York', 'NY', '10001', 'USA', 500, 'HQ_Guest', '2023-01-01', 5);
INSERT INTO office_locations VALUES (2, '456 Tech Blvd', 'San Jose', 'CA', '95110', 'USA', 200, 'Tech_Net', '2023-02-15', 4);
INSERT INTO departments VALUES (10, 'Engineering', 1, 1, 5000000.00, TRUE, '2020-01-01', 'eng@corp.com', '555-0001', 3);
INSERT INTO departments VALUES (20, 'Human Resources', 2, 1, 1000000.00, TRUE, '2020-01-01', 'hr@corp.com', '555-0002', 1);
INSERT INTO employees VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2021-05-20', 'Software Engineer', 5, NULL, 10, FALSE, 'Full-time', 'Jane Doe', '1234', '1990-01-01', 20);
INSERT INTO employees VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-06-15', 'HR Director', 8, NULL, 20, FALSE, 'Full-time', 'Bob Smith', '5678', '1985-05-10', 25);
INSERT INTO salary_history VALUES (100, 1, '2022-01-01', 80000.00, 85000.00, 'Annual Review', 'Admin', 'Merit', FALSE, 'ADJ-001');
INSERT INTO salary_history VALUES (101, 2, '2022-01-01', 95000.00, 100000.00, 'Promotion', 'CEO', 'Market', FALSE, 'ADJ-002');
INSERT INTO employee_performance VALUES (500, 1, '2023-12-01', 9, 'Exceeds expectations', 95.50, TRUE, 4.8, 40, FALSE);
INSERT INTO employee_performance VALUES (501, 2, '2023-12-01', 10, 'Outstanding leadership', 100.00, TRUE, 5.0, 20, FALSE);
INSERT INTO project_assignments VALUES (1000, 1, 'ALPHA-01', '2023-01-01', '2024-01-01', 'Lead Developer', 160, 'Active', TRUE, 3);
INSERT INTO project_assignments VALUES (1001, 2, 'HR-TRANS-24', '2023-06-01', '2025-06-01', 'Program Manager', 120, 'Planning', FALSE, 2);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_messenger_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number_hashed VARCHAR(255);
ALTER TABLE employees ADD COLUMN tax_filing_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN retirement_contribution_rate NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN disability_status BOOLEAN;
ALTER TABLE employees ADD COLUMN veteran_status BOOLEAN;
ALTER TABLE departments ADD COLUMN regional_headquarters_id INTEGER;
ALTER TABLE departments ADD COLUMN business_unit_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN compliance_officer_id INTEGER;
ALTER TABLE departments ADD COLUMN secondary_location_id INTEGER;
ALTER TABLE departments ADD COLUMN server_room_access_level INTEGER;
ALTER TABLE departments ADD COLUMN energy_consumption_index NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN primary_cloud_provider VARCHAR(50);
ALTER TABLE departments ADD COLUMN remote_work_policy_version VARCHAR(10);
ALTER TABLE departments ADD COLUMN incident_response_team_lead VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE office_locations ADD COLUMN latitude NUMERIC(10, 8);
ALTER TABLE office_locations ADD COLUMN longitude NUMERIC(11, 8);
ALTER TABLE office_locations ADD COLUMN parking_spaces_available INTEGER;
ALTER TABLE office_locations ADD COLUMN cafeteria_availability BOOLEAN;
ALTER TABLE office_locations ADD COLUMN keycard_system_model VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN building_architect VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN janitorial_service_provider VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN smoking_policy_code VARCHAR(20);
ALTER TABLE office_locations ADD COLUMN total_square_footage NUMERIC(15, 2);
ALTER TABLE office_locations ADD COLUMN disaster_recovery_site_id INTEGER;
ALTER TABLE salary_history ADD COLUMN pay_cycle_type VARCHAR(20);
ALTER TABLE salary_history ADD COLUMN bank_routing_number VARCHAR(20);
ALTER TABLE salary_history ADD COLUMN is_bonus_included BOOLEAN;
ALTER TABLE salary_history ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE salary_history ADD COLUMN manager_approval_timestamp TIMESTAMP;
ALTER TABLE salary_history ADD COLUMN pay_stub_identifier VARCHAR(100);
ALTER TABLE salary_history ADD COLUMN deduction_code_set VARCHAR(50);
ALTER TABLE salary_history ADD COLUMN tax_jurisdiction_id INTEGER;
ALTER TABLE salary_history ADD COLUMN gross_pay_pre_tax NUMERIC(15, 2);
ALTER TABLE salary_history ADD COLUMN net_pay_after_tax NUMERIC(15, 2);
ALTER TABLE employee_performance ADD COLUMN training_budget_consumed NUMERIC(12, 2);
ALTER TABLE employee_performance ADD COLUMN mentor_assigned_emp_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN future_growth_potential_rating INTEGER;
ALTER TABLE employee_performance ADD COLUMN career_path_trajectory VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN next_review_due_date DATE;
ALTER TABLE employee_performance ADD COLUMN recognition_award_code VARCHAR(20);
ALTER TABLE employee_performance ADD COLUMN disciplinary_record_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN peer_review_count INTEGER;
ALTER TABLE employee_performance ADD COLUMN self_assessment_text TEXT;
ALTER TABLE employee_performance ADD COLUMN management_approval_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN client_billing_rate NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN hardware_provisioned_tag VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN software_license_seats_used INTEGER;
ALTER TABLE project_assignments ADD COLUMN travel_expenses_preapproved NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN project_manager_emp_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN internal_charge_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN deliverables_expected_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN client_satisfaction_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_notes TEXT;