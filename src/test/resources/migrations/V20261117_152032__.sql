DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    established_date DATE,
    internal_code VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(100),
    contact_email VARCHAR(255),
    office_floor INT,
    building_id INT,
    region VARCHAR(50),
    fax_number VARCHAR(20),
    description TEXT
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INT,
    job_title VARCHAR(50),
    phone_number VARCHAR(20),
    birth_date DATE,
    address_street VARCHAR(100),
    address_city VARCHAR(50),
    address_zip VARCHAR(10),
    is_full_time BOOLEAN DEFAULT TRUE,
    security_clearance_level INT,
    emergency_contact VARCHAR(100),
    supervisor_id INT,
    social_security_number VARCHAR(11)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INT,
    assigned_dept_id INT,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(20),
    lead_developer_id INT,
    client_name VARCHAR(100),
    contract_value NUMERIC(15, 2),
    is_confidential BOOLEAN DEFAULT FALSE,
    project_type VARCHAR(50),
    milestone_count INT
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    hours_allocated INT,
    start_date DATE,
    end_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    performance_rating INT,
    comments TEXT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(150),
    description TEXT,
    due_date DATE,
    priority INT,
    is_completed BOOLEAN DEFAULT FALSE,
    completed_at TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    assigned_to_emp_id INT,
    estimated_hours INT,
    actual_hours INT,
    dependency_task_id INT,
    tags VARCHAR(255)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'North Wing', '2020-01-01', 'ENG01', TRUE, 'Alice Smith', 'eng@corp.com', 3, 101, 'West', '555-0101', 'Core development team');
INSERT INTO departments VALUES (2, 'Marketing', 250000.00, 'South Wing', '2021-05-15', 'MKT01', TRUE, 'Bob Jones', 'mkt@corp.com', 2, 102, 'East', '555-0102', 'Outreach and growth');

INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', '2022-02-01', 85000.00, 1, 'Senior Dev', '555-0111', '1990-01-01', '123 Maple St', 'New York', '10001', TRUE, 3, 'Jane Doe', NULL, '123-45-6789');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', '2022-03-10', 90000.00, 1, 'Manager', '555-0112', '1985-06-15', '456 Oak Rd', 'New York', '10002', TRUE, 4, 'John Doe', 101, '987-65-4321');

INSERT INTO projects VALUES (1001, 'Alpha Project', '2023-01-01', '2023-12-31', 1, 1, 100000.00, 'IN_PROGRESS', 101, 'Global Corp', 150000.00, FALSE, 'Software', 5);
INSERT INTO projects VALUES (1002, 'Beta Project', '2023-02-01', '2023-11-30', 2, 2, 50000.00, 'PLANNING', 102, 'Local Biz', 75000.00, TRUE, 'Research', 3);

INSERT INTO project_assignments VALUES (1, 1001, 101, 'Lead Dev', 1000, '2023-01-01', '2023-12-31', TRUE, 5, 'Excellent performance');
INSERT INTO project_assignments VALUES (2, 1002, 102, 'Project Lead', 500, '2023-02-01', '2023-11-30', TRUE, 5, 'High priority');

INSERT INTO project_tasks VALUES (5001, 1001, 'Setup DB', 'Initialize PostgreSQL tables', '2023-01-10', 1, FALSE, NULL, CURRENT_TIMESTAMP, 101, 20, 0, NULL, 'db,setup');
INSERT INTO project_tasks VALUES (5002, 1001, 'Write API', 'Build REST endpoints', '2023-02-15', 2, FALSE, NULL, CURRENT_TIMESTAMP, 101, 80, 0, 5001, 'api,dev');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN ethnicity VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN years_of_service INT;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN native_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN residency_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN workstation_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN keycard_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN library_access_level INT;
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN gym_membership_active BOOLEAN;
ALTER TABLE employees ADD COLUMN cafeteria_allowance NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN current_project_count INT;
ALTER TABLE employees ADD COLUMN average_task_completion_time INTERVAL;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN password_expiry_date DATE;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN linkedin_profile_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE employees ADD COLUMN clearance_expiration_date DATE;
ALTER TABLE employees ADD COLUMN travel_preference_seat VARCHAR(10);
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE employees ADD COLUMN t_shirt_size VARCHAR(5);
ALTER TABLE employees ADD COLUMN shoe_size NUMERIC(4,1);
ALTER TABLE employees ADD COLUMN blood_donor_status BOOLEAN;
ALTER TABLE employees ADD COLUMN organ_donor_status BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_communication_channel VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_laptop_serial VARCHAR(100);
ALTER TABLE employees ADD COLUMN company_car_model VARCHAR(50);
ALTER TABLE employees ADD COLUMN has_security_clearance BOOLEAN;
ALTER TABLE employees ADD COLUMN security_pin_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN total_vacation_days_accrued INT;
ALTER TABLE employees ADD COLUMN sick_leave_days_remaining INT;
ALTER TABLE employees ADD COLUMN maternity_paternity_leave_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN disciplinary_record_count INT;
ALTER TABLE employees ADD COLUMN performance_review_cycle_months INT;
ALTER TABLE employees ADD COLUMN last_performance_score NUMERIC(3,1);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN alma_mater VARCHAR(100);
ALTER TABLE employees ADD COLUMN degree_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN major_subject VARCHAR(100);
ALTER TABLE employees ADD COLUMN alumni_association_member BOOLEAN;
ALTER TABLE employees ADD COLUMN is_union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN union_rep_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN union_dues_deduction_amount NUMERIC(8,2);
ALTER TABLE employees ADD COLUMN internal_wiki_page_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN badge_access_logs_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN biometric_scan_stored BOOLEAN;
ALTER TABLE employees ADD COLUMN user_timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_theme_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN auto_save_settings_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN dark_mode_active BOOLEAN;
ALTER TABLE employees ADD COLUMN default_locale VARCHAR(10);
ALTER TABLE employees ADD COLUMN profile_picture_blob_reference VARCHAR(255);
ALTER TABLE employees ADD COLUMN has_signed_nda BOOLEAN;
ALTER TABLE employees ADD COLUMN nda_signing_date DATE;
ALTER TABLE employees ADD COLUMN has_signed_ip_agreement BOOLEAN;
ALTER TABLE employees ADD COLUMN ip_agreement_date DATE;
ALTER TABLE employees ADD COLUMN code_of_conduct_version VARCHAR(10);
ALTER TABLE employees ADD COLUMN last_training_date DATE;
ALTER TABLE employees ADD COLUMN mandatory_training_pending BOOLEAN;
ALTER TABLE employees ADD COLUMN training_module_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN mentor_id INT;
ALTER TABLE employees ADD COLUMN mentee_id INT;
ALTER TABLE employees ADD COLUMN personal_web_page_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(50);
ALTER TABLE employees ADD COLUMN discord_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_user_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN jira_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN confluence_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN vpn_access_allowed BOOLEAN;
ALTER TABLE employees ADD COLUMN home_network_ip_whitelist BOOLEAN;
ALTER TABLE employees ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN mfa_backup_codes_generated BOOLEAN;
ALTER TABLE employees ADD COLUMN last_mfa_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN hardware_token_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN session_timeout_minutes INT;
ALTER TABLE employees ADD COLUMN file_upload_quota_mb INT;
ALTER TABLE employees ADD COLUMN cloud_storage_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN backup_email_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN recovery_phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(50);
ALTER TABLE employees ADD COLUMN has_pets BOOLEAN;
ALTER TABLE employees ADD COLUMN hobbies_text_blob TEXT;
ALTER TABLE employees ADD COLUMN is_currently_on_leave BOOLEAN;
ALTER TABLE employees ADD COLUMN expected_return_date DATE;
ALTER TABLE employees ADD COLUMN payroll_bank_account_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN payroll_routing_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN payroll_bank_name VARCHAR(100)