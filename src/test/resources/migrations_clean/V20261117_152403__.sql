DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS intern_user;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_level INT DEFAULT 1,
    performance_rating DECIMAL(3, 2),
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    budget NUMERIC(15, 2),
    head_employee_id INT REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    deadline DATE,
    priority_level VARCHAR(20),
    assigned_dept_id INT REFERENCES departments(dept_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description TEXT,
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    estimated_hours INT,
    status VARCHAR(50) DEFAULT 'PENDING'
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_name VARCHAR(100),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    member_id INT REFERENCES project_members(member_id),
    task_id INT REFERENCES project_tasks(task_id),
    hours_logged INT DEFAULT 0
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON project_tasks TO intern_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_rank INT;
ALTER TABLE employees ADD COLUMN security_clearance_level INT;
ALTER TABLE employees ADD COLUMN access_key_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN badge_number INT;
ALTER TABLE employees ADD COLUMN manager_id INT;
ALTER TABLE employees ADD COLUMN employment_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN skills_list TEXT;
ALTER TABLE employees ADD COLUMN language_proficiencies TEXT;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN notice_period_days INT;
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN dental_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(50);
ALTER TABLE employees ADD COLUMN payroll_cycle VARCHAR(50);
ALTER TABLE employees ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN tax_residency VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN intranet_profile_url TEXT;
ALTER TABLE employees ADD COLUMN last_login_timestamp TIMESTAMP;
ALTER TABLE employees ADD COLUMN current_session_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN notification_preferences TEXT;
ALTER TABLE employees ADD COLUMN default_view_layout VARCHAR(50);
ALTER TABLE employees ADD COLUMN display_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN company_car_plate VARCHAR(20);
ALTER TABLE employees ADD COLUMN equipment_serial_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN laptop_model VARCHAR(50);
ALTER TABLE employees ADD COLUMN monitor_count INT;
ALTER TABLE employees ADD COLUMN desk_location_grid VARCHAR(10);
ALTER TABLE employees ADD COLUMN coffee_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN preferred_meeting_time TIME;
ALTER TABLE employees ADD COLUMN internal_wiki_contributions INT;
ALTER TABLE employees ADD COLUMN patent_count INT;
ALTER TABLE employees ADD COLUMN publication_count INT;
ALTER TABLE employees ADD COLUMN internal_award_count INT;
ALTER TABLE employees ADD COLUMN mentorship_program_active BOOLEAN;
ALTER TABLE employees ADD COLUMN training_hours_completed INT;
ALTER TABLE employees ADD COLUMN library_access_granted BOOLEAN;
ALTER TABLE employees ADD COLUMN gym_membership_active BOOLEAN;
ALTER TABLE employees ADD COLUMN transit_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN cafeteria_card_balance NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN annual_leave_days INT;
ALTER TABLE employees ADD COLUMN carryover_leave_days INT;
ALTER TABLE employees ADD COLUMN maternity_paternity_leave_active BOOLEAN;
ALTER TABLE employees ADD COLUMN sabbatical_eligibility_date DATE;
ALTER TABLE employees ADD COLUMN disability_status BOOLEAN;
ALTER TABLE employees ADD COLUMN veterans_status BOOLEAN;
ALTER TABLE employees ADD COLUMN ethnic_origin VARCHAR(50);
ALTER TABLE employees ADD COLUMN gender_identity VARCHAR(50);
ALTER TABLE employees ADD COLUMN sexual_orientation VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN number_of_dependents INT;
ALTER TABLE employees ADD COLUMN next_of_kin VARCHAR(100);
ALTER TABLE employees ADD COLUMN next_of_kin_relationship VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN linkedin_profile_url TEXT;
ALTER TABLE employees ADD COLUMN github_profile_url TEXT;
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN current_location_coordinates VARCHAR(50);
ALTER TABLE employees ADD COLUMN device_uuid VARCHAR(100);
ALTER TABLE employees ADD COLUMN ip_address_last_seen VARCHAR(50);
ALTER TABLE employees ADD COLUMN mac_address_registered VARCHAR(20);
ALTER TABLE employees ADD COLUMN vpn_access_level INT;
ALTER TABLE employees ADD COLUMN cloud_storage_quota_gb INT;
ALTER TABLE employees ADD COLUMN email_alias VARCHAR(100);
ALTER TABLE employees ADD COLUMN signature_text TEXT;
ALTER TABLE employees ADD COLUMN public_key_fingerprint VARCHAR(255);
ALTER TABLE employees ADD COLUMN secondary_factor_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN hardware_token_id VARCHAR(100)