DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS read_only_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    budget INTEGER,
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE task_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assigned_date DATE
);

CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50)
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-01', 90000, 'Lead Dev');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-02-15', 85000, 'Senior Dev');
INSERT INTO projects VALUES (1, 'Alpha Project', '2023-01-01', '2023-12-31', 101, 100000, 'Active');
INSERT INTO tasks VALUES (500, 1, 'Database Schema', 'Design core schema', 1, '2023-05-01');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN certification_level INTEGER;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN linkedin_url TEXT;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(10);
ALTER TABLE employees ADD COLUMN company_car_plate VARCHAR(15);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN has_security_card BOOLEAN;
ALTER TABLE employees ADD COLUMN office_key_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN desk_location VARCHAR(50);
ALTER TABLE employees ADD COLUMN mentorship_count INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE employees ADD COLUMN military_service BOOLEAN;
ALTER TABLE employees ADD COLUMN education_degree VARCHAR(50);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN tax_identification_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(50);
ALTER TABLE employees ADD COLUMN life_insurance_beneficiary VARCHAR(100);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN number_of_children INTEGER;
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN membership_clubs TEXT;
ALTER TABLE employees ADD COLUMN volunteer_activity_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN last_salary_review_date DATE;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN manager_id_reference INTEGER;
ALTER TABLE employees ADD COLUMN office_access_level INTEGER;
ALTER TABLE employees ADD COLUMN data_access_level INTEGER;
ALTER TABLE employees ADD COLUMN ip_restriction_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN two_factor_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN password_expiry_date DATE;
ALTER TABLE employees ADD COLUMN account_locked BOOLEAN;
ALTER TABLE employees ADD COLUMN last_failed_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN failed_login_attempts INTEGER;
ALTER TABLE employees ADD COLUMN audit_log_active BOOLEAN;
ALTER TABLE employees ADD COLUMN regional_office_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN project_lead_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN travel_allowance_limit NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN expense_approval_limit NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN equipment_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN laptop_model VARCHAR(50);
ALTER TABLE employees ADD COLUMN software_license_key VARCHAR(100);
ALTER TABLE employees ADD COLUMN primary_project_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_project_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN public_profile_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN bio_text TEXT;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN nickname VARCHAR(30);
ALTER TABLE employees ADD COLUMN social_security_number_mask VARCHAR(15);
ALTER TABLE employees ADD COLUMN visa_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE employees ADD COLUMN work_permit_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN residence_permit_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN local_tax_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN salary_currency VARCHAR(5);
ALTER TABLE employees ADD COLUMN payment_frequency VARCHAR(20);
ALTER TABLE employees ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN tax_filing_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address_line1 TEXT;
ALTER TABLE employees ADD COLUMN home_address_city VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address_zipcode VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address_country VARCHAR(50);
ALTER TABLE employees ADD COLUMN commute_distance_km NUMERIC(6, 2);
ALTER TABLE employees ADD COLUMN public_transport_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN parking_permit_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN bike_storage_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN locker_id VARCHAR(10);
ALTER TABLE employees ADD COLUMN entry_badge_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN digital_signature_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN encryption_public_key TEXT;
ALTER TABLE employees ADD COLUMN remote_vpn_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN network_id VARCHAR(30);
ALTER TABLE employees ADD COLUMN cloud_access_level INTEGER;
ALTER TABLE employees ADD COLUMN database_access_level INTEGER;
ALTER TABLE employees ADD COLUMN printer_access_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN office_badge_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN clearance_code_internal VARCHAR(50);
ALTER TABLE employees ADD COLUMN facility_access_list TEXT;
ALTER TABLE employees ADD COLUMN last_update_user VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_update_timestamp TIMESTAMP;
ALTER TABLE employees ADD COLUMN created_by_user VARCHAR(50);