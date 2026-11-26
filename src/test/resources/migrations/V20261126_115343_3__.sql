DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(100),
    floor_number INT
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INT REFERENCES departments(dept_id),
    salary INT,
    hire_date DATE,
    position_title VARCHAR(100),
    is_remote BOOLEAN DEFAULT FALSE,
    years_of_experience INT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INT,
    assigned_dept INT REFERENCES departments(dept_id),
    project_description TEXT,
    estimated_hours INT,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(emp_id),
    task_description TEXT,
    deadline TIMESTAMP,
    status_code VARCHAR(50),
    priority_weight INT,
    is_urgent BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments (dept_id, dept_name, office_location, budget, floor_number) VALUES (1, 'Engineering', 'Building A', 500000.00, 2);
INSERT INTO departments (dept_id, dept_name, office_location, budget, floor_number) VALUES (2, 'HR', 'Building B', 150000.00, 1);
INSERT INTO departments (dept_id, dept_name, office_location, budget, floor_number) VALUES (3, 'Marketing', 'Building C', 250000.00, 3);
INSERT INTO departments (dept_id, dept_name, office_location, budget, floor_number) VALUES (4, 'Finance', 'Building D', 300000.00, 4);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, position_title, years_of_experience) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000, '2020-01-15', 'Lead Dev', 8);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, position_title, years_of_experience) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 85000, '2021-03-22', 'Backend Dev', 5);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, position_title, years_of_experience) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, 70000, '2019-06-10', 'HR Specialist', 4);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, position_title, years_of_experience) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 3, 90000, '2022-01-05', 'Marketing Lead', 7);

INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, assigned_dept, estimated_hours) VALUES (1, 'Migration V1', '2023-01-01', '2023-12-31', 1, 1, 1200);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, assigned_dept, estimated_hours) VALUES (2, 'Brand Refresh', '2023-02-01', '2023-06-01', 2, 3, 500);

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, deadline, status_code, priority_weight) VALUES (1, 1, 101, 'Setup DB schemas', '2023-02-01 12:00:00', 'IN_PROGRESS', 10);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, deadline, status_code, priority_weight) VALUES (2, 1, 102, 'Implement Auth', '2023-03-01 12:00:00', 'PENDING', 9);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, deadline, status_code, priority_weight) VALUES (3, 2, 104, 'Review Logo', '2023-03-15 09:00:00', 'COMPLETED', 5);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN ssn_last_four VARCHAR(4);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_desk_id INT;
ALTER TABLE employees ADD COLUMN parking_spot_id INT;
ALTER TABLE employees ADD COLUMN security_clearance_level INT;
ALTER TABLE employees ADD COLUMN access_key_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN citizenship VARCHAR(50);
ALTER TABLE employees ADD COLUMN university_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN degree_type VARCHAR(100);
ALTER TABLE employees ADD COLUMN graduation_year INT;
ALTER TABLE employees ADD COLUMN native_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN other_languages TEXT;
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN preferred_work_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_laptop_model VARCHAR(100);
ALTER TABLE employees ADD COLUMN employee_rank INT;
ALTER TABLE employees ADD COLUMN mentor_id INT;
ALTER TABLE employees ADD COLUMN office_building_id INT;
ALTER TABLE employees ADD COLUMN building_access_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN medical_condition_alert BOOLEAN;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN military_service_years INT;
ALTER TABLE employees ADD COLUMN total_vacation_days INT;
ALTER TABLE employees ADD COLUMN current_vacation_used INT;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN tax_bracket_id INT;
ALTER TABLE employees ADD COLUMN pension_plan_id INT;
ALTER TABLE employees ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE employees ADD COLUMN insurance_policy_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN primary_emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN primary_emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_station_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN project_allocation_percentage INT;
ALTER TABLE employees ADD COLUMN training_completed_count INT;
ALTER TABLE employees ADD COLUMN performance_rating_last_year INT;
ALTER TABLE employees ADD COLUMN performance_rating_two_years_ago INT;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN next_review_due_date DATE;
ALTER TABLE employees ADD COLUMN manager_id INT;
ALTER TABLE employees ADD COLUMN department_head_id INT;
ALTER TABLE employees ADD COLUMN previous_employer_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN previous_salary INT;
ALTER TABLE employees ADD COLUMN resignation_reason TEXT;
ALTER TABLE employees ADD COLUMN rehire_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN disciplinary_record_count INT;
ALTER TABLE employees ADD COLUMN security_violation_count INT;
ALTER TABLE employees ADD COLUMN training_material_accessed_count INT;
ALTER TABLE employees ADD COLUMN last_access_timestamp TIMESTAMP;
ALTER TABLE employees ADD COLUMN active_session_count INT;
ALTER TABLE employees ADD COLUMN primary_system_ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN hardware_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN software_license_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN printer_access_privileges BOOLEAN;
ALTER TABLE employees ADD COLUMN web_portal_access_level INT;
ALTER TABLE employees ADD COLUMN intranet_access_granted BOOLEAN;
ALTER TABLE employees ADD COLUMN cloud_storage_limit_gb INT;
ALTER TABLE employees ADD COLUMN email_quota_mb INT;
ALTER TABLE employees ADD COLUMN remote_login_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN hardware_token_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN login_failure_count INT;
ALTER TABLE employees ADD COLUMN password_last_updated TIMESTAMP;
ALTER TABLE employees ADD COLUMN bio_data_template_version VARCHAR(20);
ALTER TABLE employees ADD COLUMN desk_phone_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN company_car_plate_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_zone_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN cafeteria_subscription_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_screening_date DATE;
ALTER TABLE employees ADD COLUMN background_check_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN drug_test_result VARCHAR(50);
ALTER TABLE employees ADD COLUMN professional_license_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_contribution_rate NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN retirement_fund_contribution_rate NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN yearly_training_budget NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN preferred_vacation_season VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_evacuation_assembly_point VARCHAR(50);
ALTER TABLE employees ADD COLUMN company_phone_model VARCHAR(50);
ALTER TABLE employees ADD COLUMN mobile_device_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_mail_routing_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN special_needs_accommodations TEXT;
ALTER TABLE employees ADD COLUMN language_proficiency_score INT;
ALTER TABLE employees ADD COLUMN personality_test_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_collaborators_list TEXT;
ALTER TABLE employees ADD COLUMN exit_interview_completed BOOLEAN;
ALTER TABLE employees ADD COLUMN severance_package_amount NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN full_time_equivalent_ratio NUMERIC(3,2);
ALTER TABLE employees ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN pay_frequency_days INT;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_routing_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN payroll_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_residency_country VARCHAR(100);
ALTER TABLE employees ADD COLUMN legal_entity_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE employees ADD COLUMN work_permit_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN employment_contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN signature_file_reference VARCHAR(255);
ALTER TABLE employees ADD COLUMN id_card_photo_reference VARCHAR(255);
ALTER TABLE employees ADD COLUMN digital_signature_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN signature_algorithm VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_audit_date DATE;
ALTER TABLE employees ADD COLUMN auditor_id INT;
ALTER TABLE employees ADD COLUMN audit_notes TEXT;
ALTER TABLE employees ADD COLUMN record_integrity_hash VARCHAR(256);
ALTER TABLE employees ADD COLUMN data_classification_level INT;
ALTER TABLE employees ADD COLUMN archive_status BOOLEAN;
ALTER TABLE employees ADD COLUMN archival_date DATE;
ALTER TABLE employees ADD COLUMN data_deletion_policy_id INT;
ALTER TABLE employees ADD COLUMN retention_end_date DATE;
ALTER TABLE employees ADD COLUMN privacy_consent_granted BOOLEAN;
ALTER TABLE employees ADD COLUMN gdpr_compliance_check_date DATE;
ALTER TABLE employees ADD COLUMN data_controller_id INT;
ALTER TABLE employees ADD COLUMN data_processor_id INT;
ALTER TABLE employees ADD COLUMN cross_border_transfer_authorized BOOLEAN;
ALTER TABLE employees ADD COLUMN personal_data_usage_consent BOOLEAN;
ALTER TABLE employees ADD COLUMN automated_decision_opt_out BOOLEAN;
ALTER TABLE employees ADD COLUMN marketing_contact_consent BOOLEAN;
ALTER TABLE employees ADD COLUMN tracking_pixel_consent BOOLEAN;
ALTER TABLE employees ADD COLUMN cookie_consent_status BOOLEAN;
ALTER TABLE employees ADD COLUMN session_log_retention_days INT;
ALTER TABLE employees ADD COLUMN device_fingerprint_id VARCHAR(256);
ALTER TABLE employees ADD COLUMN biometric_id_reference VARCHAR(256);
ALTER TABLE employees ADD COLUMN system_role_id INT;
ALTER TABLE employees ADD COLUMN access_granted_timestamp TIMESTAMP;
ALTER TABLE employees ADD COLUMN last_password_reset_source VARCHAR(50);
ALTER TABLE employees ADD COLUMN session_timeout_threshold_minutes INT;
ALTER TABLE employees ADD COLUMN max_concurrent_logins INT;
ALTER TABLE employees ADD COLUMN account_locked_status BOOLEAN;
ALTER TABLE employees ADD COLUMN account_locked_reason TEXT;
ALTER TABLE employees ADD COLUMN password_history_mask VARCHAR(255)