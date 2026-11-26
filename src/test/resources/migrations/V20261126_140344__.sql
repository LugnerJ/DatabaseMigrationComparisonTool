DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    access_level INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    role_id INTEGER REFERENCES roles(role_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_code INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(200)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_summary VARCHAR(500),
    task_details TEXT,
    deadline TIMESTAMP,
    status_code INTEGER,
    estimated_hours NUMERIC(5, 1)
);

INSERT INTO roles (role_id, role_name, access_level, description) VALUES 
(1, 'Administrator', 10, 'Full System Access'),
(2, 'Project Manager', 5, 'Manage Projects and Tasks'),
(3, 'Developer', 3, 'Manage Assigned Tasks'),
(4, 'Intern', 1, 'Read Only Access');

INSERT INTO departments (dept_id, dept_name, budget, location) VALUES 
(101, 'Engineering', 500000.00, 'New York'),
(102, 'Marketing', 250000.00, 'San Francisco'),
(103, 'Human Resources', 150000.00, 'Chicago');

INSERT INTO employees (emp_id, first_name, last_name, email, role_id, dept_id, salary) VALUES
(1, 'Alice', 'Smith', 'alice@company.com', 1, 101, 95000.00),
(2, 'Bob', 'Jones', 'bob@company.com', 2, 101, 85000.00),
(3, 'Charlie', 'Davis', 'charlie@company.com', 3, 101, 75000.00);

INSERT INTO projects (project_id, project_name, start_date, manager_id, priority_code) VALUES
(1, 'Cloud Migration', '2023-01-01', 2, 1),
(2, 'Security Audit', '2023-06-01', 1, 2);

INSERT INTO project_members (member_id, project_id, emp_id, role_description) VALUES
(1, 1, 3, 'Lead Frontend'),
(2, 2, 2, 'Compliance Auditor');

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_summary, deadline, status_code) VALUES
(1001, 1, 3, 'Database schema design', '2023-12-31 23:59:59', 1),
(1002, 2, 2, 'Check firewall logs', '2023-12-31 23:59:59', 1);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE employees ADD COLUMN parking_spot_id INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_level INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN total_vacation_days INTEGER;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN team_lead_id INTEGER;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN medical_notes TEXT;
ALTER TABLE employees ADD COLUMN skill_tags TEXT;
ALTER TABLE employees ADD COLUMN preferred_laptop_model VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_messenger_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN current_project_count INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN previous_company VARCHAR(255);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN education_degree VARCHAR(255);
ALTER TABLE employees ADD COLUMN professional_bio TEXT;
ALTER TABLE employees ADD COLUMN has_security_clearance BOOLEAN;
ALTER TABLE employees ADD COLUMN internal_ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN office_desk_number INTEGER;
ALTER TABLE employees ADD COLUMN keyboard_layout VARCHAR(50);
ALTER TABLE employees ADD COLUMN monitor_count INTEGER;
ALTER TABLE employees ADD COLUMN dietary_restriction VARCHAR(255);
ALTER TABLE employees ADD COLUMN shoe_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN project_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN shift_start_time TIME;
ALTER TABLE employees ADD COLUMN shift_end_time TIME;
ALTER TABLE employees ADD COLUMN monthly_travel_allowance NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN hardware_lease_end_date DATE;
ALTER TABLE employees ADD COLUMN software_access_flags INTEGER;
ALTER TABLE employees ADD COLUMN training_completion_date DATE;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN has_signed_nda BOOLEAN;
ALTER TABLE employees ADD COLUMN has_signed_code_of_conduct BOOLEAN;
ALTER TABLE employees ADD COLUMN ip_security_zone_id INTEGER;
ALTER TABLE employees ADD COLUMN data_classification_level INTEGER;
ALTER TABLE employees ADD COLUMN biometric_id_hash VARCHAR(255);
ALTER TABLE employees ADD COLUMN digital_signature_public_key TEXT;
ALTER TABLE employees ADD COLUMN active_directory_guid VARCHAR(50);
ALTER TABLE employees ADD COLUMN workstation_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_os_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN second_monitor_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN has_hardware_token BOOLEAN;
ALTER TABLE employees ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN account_expiry_date DATE;
ALTER TABLE employees ADD COLUMN password_last_rotated DATE;
ALTER TABLE employees ADD COLUMN session_timeout_minutes INTEGER;
ALTER TABLE employees ADD COLUMN access_time_restriction_start TIME;
ALTER TABLE employees ADD COLUMN access_time_restriction_end TIME;
ALTER TABLE employees ADD COLUMN office_access_card_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN building_gate_id INTEGER;
ALTER TABLE employees ADD COLUMN cafeteria_account_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN company_car_plate VARCHAR(20);
ALTER TABLE employees ADD COLUMN company_credit_card_limit NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN travel_document_expiry DATE;
ALTER TABLE employees ADD COLUMN tax_residency_country VARCHAR(100);
ALTER TABLE employees ADD COLUMN legal_middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_city VARCHAR(100);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN number_of_dependents INTEGER;
ALTER TABLE employees ADD COLUMN blood_donor_status BOOLEAN;
ALTER TABLE employees ADD COLUMN allergy_notes TEXT;
ALTER TABLE employees ADD COLUMN vaccination_status VARCHAR(100);
ALTER TABLE employees ADD COLUMN vision_correction_strength VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_work_hours_start TIME;
ALTER TABLE employees ADD COLUMN preferred_work_hours_end TIME;
ALTER TABLE employees ADD COLUMN coffee_preference VARCHAR(100);
ALTER TABLE employees ADD COLUMN desk_height_cm INTEGER;
ALTER TABLE employees ADD COLUMN ergonomic_chair_type VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_web_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN professional_social_link VARCHAR(255);
ALTER TABLE employees ADD COLUMN hobbies_text TEXT;
ALTER TABLE employees ADD COLUMN internal_recognition_points INTEGER;
ALTER TABLE employees ADD COLUMN mentorship_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN goal_setting_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_performance_review_date DATE;
ALTER TABLE employees ADD COLUMN office_key_fob_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN locker_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN building_entry_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN alarm_system_pin_hash VARCHAR(255);
ALTER TABLE employees ADD COLUMN server_room_access_level INTEGER;
ALTER TABLE employees ADD COLUMN courier_preference VARCHAR(100);
ALTER TABLE employees ADD COLUMN stationary_allowance_annual NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN printing_quota_pages_per_month INTEGER;
ALTER TABLE employees ADD COLUMN library_access_level INTEGER;
ALTER TABLE employees ADD COLUMN newsletter_subscription_status BOOLEAN;
ALTER TABLE employees ADD COLUMN internal_blog_post_count INTEGER;
ALTER TABLE employees ADD COLUMN wiki_contribution_count INTEGER;
ALTER TABLE employees ADD COLUMN board_member_status BOOLEAN;
ALTER TABLE employees ADD COLUMN volunteer_hours_tracked INTEGER;
ALTER TABLE employees ADD COLUMN environmental_impact_score INTEGER;
ALTER TABLE employees ADD COLUMN carbon_offset_total NUMERIC(10, 2)